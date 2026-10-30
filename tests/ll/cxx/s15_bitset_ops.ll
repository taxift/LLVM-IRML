; ModuleID = 's15_bitset_ops.cpp'
source_filename = "s15_bitset_ops.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::bitset" = type { %"class.std::__1::__bitset" }
%"class.std::__1::__bitset" = type { [64 x i64] }
%"class.std::__1::__bit_iterator.10" = type <{ ptr, i32, [4 x i8] }>
%"class.std::__1::bitset.2" = type { %"class.std::__1::__bitset.3" }
%"class.std::__1::__bitset.3" = type { i64 }
%"class.std::__1::basic_string" = type { %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { %"struct.std::__1::basic_string<char>::__rep" }
%"struct.std::__1::basic_string<char>::__rep" = type { %union.anon }
%union.anon = type { %"struct.std::__1::basic_string<char>::__long" }
%"struct.std::__1::basic_string<char>::__long" = type { %struct.anon.4, i64, ptr }
%struct.anon.4 = type { i64 }
%"struct.std::__1::basic_string<char>::__short" = type { %struct.anon, [0 x i8], [23 x i8] }
%struct.anon = type { i8 }
%"class.std::__1::bitset.6" = type { %"class.std::__1::__bitset.7" }
%"class.std::__1::__bitset.7" = type { i64 }
%"class.std::__1::bitset.8" = type { %"class.std::__1::__bitset.9" }
%"class.std::__1::__bitset.9" = type { [2 x i64] }
%"class.std::__1::__bit_iterator.17" = type <{ ptr, i32, [4 x i8] }>

$_ZNSt3__16bitsetILm16EEC2B8ne180100IcNS_11char_traitsIcEENS_9allocatorIcEEEERKNS_12basic_stringIT_T0_T1_EENSB_9size_typeESE_S8_S8_ = comdat any

$_ZNSt3__16bitsetILm128EElSB8ne180100Em = comdat any

$_ZNSt3__120__throw_out_of_rangeB8ne180100EPKc = comdat any

$_ZNSt12out_of_rangeC2B8ne180100EPKc = comdat any

$__clang_call_terminate = comdat any

$_ZNSt3__125__copy_backward_unalignedB8ne180100INS_8__bitsetILm1ELm32EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_ = comdat any

$_ZNSt3__124__throw_invalid_argumentB8ne180100EPKc = comdat any

$_ZNSt16invalid_argumentC2B8ne180100EPKc = comdat any

$_ZNSt3__125__copy_backward_unalignedB8ne180100INS_8__bitsetILm2ELm128EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_ = comdat any

@_ZTISt12out_of_range = external constant ptr
@_ZTVSt12out_of_range = external unnamed_addr constant { [5 x ptr] }, align 8
@.str.4 = private unnamed_addr constant [31 x i8] c"bitset string pos out of range\00", align 1
@.str.5 = private unnamed_addr constant [40 x i8] c"bitset string ctor has invalid argument\00", align 1
@_ZTISt16invalid_argument = external constant ptr
@_ZTVSt16invalid_argument = external unnamed_addr constant { [5 x ptr] }, align 8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z18bitset_sieve_counti(i32 noundef %0) local_unnamed_addr #0 !dbg !8 {
  %2 = alloca %"class.std::__1::bitset", align 8
  call void @llvm.lifetime.start.p0(i64 512, ptr nonnull %2) #14, !dbg !11
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(512) %2, i8 0, i64 512, i1 false), !dbg !12
  %3 = tail call i32 @llvm.smin.i32(i32 %0, i32 4096), !dbg !18
  %4 = icmp sgt i32 %0, 4, !dbg !19
  br i1 %4, label %35, label %5, !dbg !20

5:                                                ; preds = %60, %1
  %6 = icmp sgt i32 %0, 2, !dbg !21
  br i1 %6, label %7, label %65, !dbg !22

7:                                                ; preds = %5
  %8 = zext nneg i32 %3 to i64, !dbg !21
  %9 = add nsw i64 %8, -2, !dbg !22
  %10 = icmp ult i64 %9, 4, !dbg !22
  br i1 %10, label %32, label %11, !dbg !22

11:                                               ; preds = %7
  %12 = and i64 %9, -4, !dbg !22
  %13 = or disjoint i64 %12, 2, !dbg !22
  br label %14, !dbg !22

14:                                               ; preds = %14, %11
  %15 = phi i64 [ 0, %11 ], [ %26, %14 ]
  %16 = phi <4 x i64> [ <i64 2, i64 3, i64 4, i64 5>, %11 ], [ %27, %14 ]
  %17 = phi <4 x i64> [ zeroinitializer, %11 ], [ %25, %14 ]
  %18 = lshr <4 x i64> %16, <i64 6, i64 6, i64 6, i64 6>, !dbg !23
  %19 = getelementptr inbounds i64, ptr %2, <4 x i64> %18, !dbg !23
  %20 = and <4 x i64> %16, <i64 63, i64 63, i64 63, i64 63>, !dbg !30
  %21 = call <4 x i64> @llvm.masked.gather.v4i64.v4p0(<4 x ptr> %19, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 true>, <4 x i64> poison), !dbg !31, !tbaa !35
  %22 = xor <4 x i64> %21, <i64 -1, i64 -1, i64 -1, i64 -1>, !dbg !39
  %23 = lshr <4 x i64> %22, %20, !dbg !39
  %24 = and <4 x i64> %23, <i64 1, i64 1, i64 1, i64 1>, !dbg !39
  %25 = add <4 x i64> %24, %17, !dbg !40
  %26 = add nuw i64 %15, 4
  %27 = add <4 x i64> %16, <i64 4, i64 4, i64 4, i64 4>
  %28 = icmp eq i64 %26, %12
  br i1 %28, label %29, label %14, !llvm.loop !41

29:                                               ; preds = %14
  %30 = call i64 @llvm.vector.reduce.add.v4i64(<4 x i64> %25), !dbg !22
  %31 = icmp eq i64 %9, %12, !dbg !22
  br i1 %31, label %65, label %32, !dbg !22

32:                                               ; preds = %7, %29
  %33 = phi i64 [ 2, %7 ], [ %13, %29 ]
  %34 = phi i64 [ 0, %7 ], [ %30, %29 ]
  br label %67, !dbg !22

35:                                               ; preds = %1, %60
  %36 = phi i64 [ %61, %60 ], [ 2, %1 ]
  %37 = phi i32 [ %63, %60 ], [ 4, %1 ]
  %38 = lshr i64 %36, 6, !dbg !46
  %39 = getelementptr inbounds i64, ptr %2, i64 %38, !dbg !51
  %40 = and i64 %36, 63, !dbg !52
  %41 = shl nuw i64 1, %40, !dbg !53
  %42 = load i64, ptr %39, align 8, !dbg !54, !tbaa !35
  %43 = and i64 %42, %41, !dbg !57
  %44 = icmp eq i64 %43, 0, !dbg !54
  %45 = icmp slt i32 %37, %3
  %46 = and i1 %44, %45, !dbg !58
  br i1 %46, label %47, label %60, !dbg !58

47:                                               ; preds = %35
  %48 = zext nneg i32 %37 to i64, !dbg !59
  br label %49, !dbg !59

49:                                               ; preds = %49, %47
  %50 = phi i64 [ %48, %47 ], [ %57, %49 ]
  %51 = lshr i64 %50, 6, !dbg !60
  %52 = getelementptr inbounds i64, ptr %2, i64 %51, !dbg !65
  %53 = and i64 %50, 63, !dbg !66
  %54 = shl nuw i64 1, %53, !dbg !67
  %55 = load i64, ptr %52, align 8, !dbg !68, !tbaa !35
  %56 = or i64 %55, %54, !dbg !68
  store i64 %56, ptr %52, align 8, !dbg !71, !tbaa !35
  %57 = add i64 %50, %36, !dbg !72
  %58 = trunc i64 %57 to i32, !dbg !73
  %59 = icmp sgt i32 %3, %58, !dbg !73
  br i1 %59, label %49, label %60, !dbg !59, !llvm.loop !74

60:                                               ; preds = %49, %35
  %61 = add nuw i64 %36, 1, !dbg !76
  %62 = trunc i64 %61 to i32, !dbg !77
  %63 = mul nsw i32 %62, %62, !dbg !77
  %64 = icmp slt i32 %63, %3, !dbg !19
  br i1 %64, label %35, label %5, !dbg !20, !llvm.loop !78

65:                                               ; preds = %67, %29, %5
  %66 = phi i64 [ 0, %5 ], [ %30, %29 ], [ %77, %67 ], !dbg !79
  call void @llvm.lifetime.end.p0(i64 512, ptr nonnull %2) #14, !dbg !80
  ret i64 %66, !dbg !81

67:                                               ; preds = %32, %67
  %68 = phi i64 [ %78, %67 ], [ %33, %32 ]
  %69 = phi i64 [ %77, %67 ], [ %34, %32 ]
  %70 = lshr i64 %68, 6, !dbg !23
  %71 = getelementptr inbounds i64, ptr %2, i64 %70, !dbg !82
  %72 = and i64 %68, 63, !dbg !30
  %73 = load i64, ptr %71, align 8, !dbg !31, !tbaa !35
  %74 = xor i64 %73, -1, !dbg !39
  %75 = lshr i64 %74, %72, !dbg !39
  %76 = and i64 %75, 1, !dbg !39
  %77 = add i64 %76, %69, !dbg !40
  %78 = add nuw nsw i64 %68, 1, !dbg !83
  %79 = icmp eq i64 %78, %8, !dbg !21
  br i1 %79, label %65, label %67, !dbg !22, !llvm.loop !84
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z15bitset_popcounty(i64 noundef %0) local_unnamed_addr #0 personality ptr @__gxx_personality_v0 !dbg !85 {
  %2 = tail call i64 @llvm.ctpop.i64(i64 %0), !dbg !86, !range !99
  ret i64 %2, !dbg !100
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i64 @_Z12bitset_logicmm(i64 noundef %0, i64 noundef %1) local_unnamed_addr #2 personality ptr @__gxx_personality_v0 !dbg !101 {
  %3 = alloca %"class.std::__1::__bit_iterator.10", align 8
  %4 = alloca %"class.std::__1::__bit_iterator.10", align 8
  %5 = alloca %"class.std::__1::__bit_iterator.10", align 8
  %6 = alloca %"class.std::__1::__bit_iterator.10", align 8
  %7 = alloca %"class.std::__1::bitset.2", align 8
  %8 = xor i64 %1, %0, !dbg !102
  %9 = and i64 %8, 4294967295, !dbg !102
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %7), !dbg !109
  store i64 %9, ptr %7, align 8, !dbg !109
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %6) #14, !dbg !112
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %3), !dbg !115
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %4), !dbg !115
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %5), !dbg !115
  store ptr %7, ptr %3, align 8, !dbg !118, !tbaa !121, !noalias !125
  %10 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %3, i64 0, i32 1, !dbg !128
  store i32 0, ptr %10, align 8, !dbg !128, !tbaa !129, !noalias !125
  store ptr %7, ptr %4, align 8, !dbg !130, !tbaa !121, !noalias !125
  %11 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %4, i64 0, i32 1, !dbg !132
  store i32 29, ptr %11, align 8, !dbg !132, !tbaa !129, !noalias !125
  store ptr %7, ptr %5, align 8, !dbg !133, !tbaa !121, !noalias !125
  %12 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %5, i64 0, i32 1, !dbg !135
  store i32 32, ptr %12, align 8, !dbg !135, !tbaa !129, !noalias !125
  invoke void @_ZNSt3__125__copy_backward_unalignedB8ne180100INS_8__bitsetILm1ELm32EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::__bit_iterator.10") align 8 %6, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5)
          to label %16 unwind label %13, !dbg !136

13:                                               ; preds = %2
  %14 = landingpad { ptr, i32 }
          catch ptr null, !dbg !137
  %15 = extractvalue { ptr, i32 } %14, 0, !dbg !137
  call void @__clang_call_terminate(ptr %15) #15, !dbg !137
  unreachable, !dbg !137

16:                                               ; preds = %2
  %17 = and i64 %0, 4294967295, !dbg !138
  %18 = and i64 %17, %1, !dbg !143
  %19 = load i64, ptr %7, align 8, !dbg !150
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3), !dbg !151
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %4), !dbg !151
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %5), !dbg !151
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %6) #14, !dbg !112
  %20 = and i64 %19, -8, !dbg !152
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %7), !dbg !150
  %21 = or i64 %20, %18, !dbg !155
  %22 = xor i64 %21, 1, !dbg !155
  ret i64 %22, !dbg !160
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @_Z16bitset_to_stringj(ptr dead_on_unwind noalias nocapture writable writeonly sret(%"class.std::__1::basic_string") align 8 %0, i32 noundef %1) local_unnamed_addr #3 personality ptr @__gxx_personality_v0 !dbg !161 {
  %3 = and i32 %1, 65535, !dbg !162
  %4 = zext nneg i32 %3 to i64, !dbg !162
  store i8 32, ptr %0, align 8, !dbg !167, !alias.scope !179
  %5 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, !dbg !184
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 1 dereferenceable(16) %5, i8 48, i64 16, i1 false), !dbg !187, !tbaa !196, !alias.scope !179
  %6 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 16, !dbg !197
  store i8 0, ptr %6, align 1, !dbg !198, !tbaa !196, !alias.scope !179
  %7 = and i64 %4, 1, !dbg !201
  %8 = icmp eq i64 %7, 0, !dbg !204
  br i1 %8, label %11, label %9, !dbg !205

9:                                                ; preds = %2
  %10 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 15, !dbg !206
  store i8 49, ptr %10, align 8, !dbg !209, !tbaa !196, !alias.scope !210
  br label %11, !dbg !211

11:                                               ; preds = %9, %2
  %12 = and i64 %4, 2, !dbg !201
  %13 = icmp eq i64 %12, 0, !dbg !204
  br i1 %13, label %16, label %14, !dbg !205

14:                                               ; preds = %11
  %15 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 14, !dbg !206
  store i8 49, ptr %15, align 1, !dbg !209, !tbaa !196, !alias.scope !210
  br label %16, !dbg !211

16:                                               ; preds = %14, %11
  %17 = and i64 %4, 4, !dbg !201
  %18 = icmp eq i64 %17, 0, !dbg !204
  br i1 %18, label %21, label %19, !dbg !205

19:                                               ; preds = %16
  %20 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 13, !dbg !206
  store i8 49, ptr %20, align 2, !dbg !209, !tbaa !196, !alias.scope !210
  br label %21, !dbg !211

21:                                               ; preds = %19, %16
  %22 = and i64 %4, 8, !dbg !201
  %23 = icmp eq i64 %22, 0, !dbg !204
  br i1 %23, label %26, label %24, !dbg !205

24:                                               ; preds = %21
  %25 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 12, !dbg !206
  store i8 49, ptr %25, align 1, !dbg !209, !tbaa !196, !alias.scope !210
  br label %26, !dbg !211

26:                                               ; preds = %24, %21
  %27 = and i64 %4, 16, !dbg !201
  %28 = icmp eq i64 %27, 0, !dbg !204
  br i1 %28, label %31, label %29, !dbg !205

29:                                               ; preds = %26
  %30 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 11, !dbg !206
  store i8 49, ptr %30, align 4, !dbg !209, !tbaa !196, !alias.scope !210
  br label %31, !dbg !211

31:                                               ; preds = %29, %26
  %32 = and i64 %4, 32, !dbg !201
  %33 = icmp eq i64 %32, 0, !dbg !204
  br i1 %33, label %36, label %34, !dbg !205

34:                                               ; preds = %31
  %35 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 10, !dbg !206
  store i8 49, ptr %35, align 1, !dbg !209, !tbaa !196, !alias.scope !210
  br label %36, !dbg !211

36:                                               ; preds = %34, %31
  %37 = and i64 %4, 64, !dbg !201
  %38 = icmp eq i64 %37, 0, !dbg !204
  br i1 %38, label %41, label %39, !dbg !205

39:                                               ; preds = %36
  %40 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 9, !dbg !206
  store i8 49, ptr %40, align 2, !dbg !209, !tbaa !196, !alias.scope !210
  br label %41, !dbg !211

41:                                               ; preds = %39, %36
  %42 = and i64 %4, 128, !dbg !201
  %43 = icmp eq i64 %42, 0, !dbg !204
  br i1 %43, label %46, label %44, !dbg !205

44:                                               ; preds = %41
  %45 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 8, !dbg !206
  store i8 49, ptr %45, align 1, !dbg !209, !tbaa !196, !alias.scope !210
  br label %46, !dbg !211

46:                                               ; preds = %44, %41
  %47 = and i64 %4, 256, !dbg !201
  %48 = icmp eq i64 %47, 0, !dbg !204
  br i1 %48, label %51, label %49, !dbg !205

49:                                               ; preds = %46
  %50 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 7, !dbg !206
  store i8 49, ptr %50, align 8, !dbg !209, !tbaa !196, !alias.scope !210
  br label %51, !dbg !211

51:                                               ; preds = %49, %46
  %52 = and i64 %4, 512, !dbg !201
  %53 = icmp eq i64 %52, 0, !dbg !204
  br i1 %53, label %56, label %54, !dbg !205

54:                                               ; preds = %51
  %55 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 6, !dbg !206
  store i8 49, ptr %55, align 1, !dbg !209, !tbaa !196, !alias.scope !210
  br label %56, !dbg !211

56:                                               ; preds = %54, %51
  %57 = and i64 %4, 1024, !dbg !201
  %58 = icmp eq i64 %57, 0, !dbg !204
  br i1 %58, label %61, label %59, !dbg !205

59:                                               ; preds = %56
  %60 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 5, !dbg !206
  store i8 49, ptr %60, align 2, !dbg !209, !tbaa !196, !alias.scope !210
  br label %61, !dbg !211

61:                                               ; preds = %59, %56
  %62 = and i64 %4, 2048, !dbg !201
  %63 = icmp eq i64 %62, 0, !dbg !204
  br i1 %63, label %66, label %64, !dbg !205

64:                                               ; preds = %61
  %65 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 4, !dbg !206
  store i8 49, ptr %65, align 1, !dbg !209, !tbaa !196, !alias.scope !210
  br label %66, !dbg !211

66:                                               ; preds = %64, %61
  %67 = and i64 %4, 4096, !dbg !201
  %68 = icmp eq i64 %67, 0, !dbg !204
  br i1 %68, label %71, label %69, !dbg !205

69:                                               ; preds = %66
  %70 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 3, !dbg !206
  store i8 49, ptr %70, align 4, !dbg !209, !tbaa !196, !alias.scope !210
  br label %71, !dbg !211

71:                                               ; preds = %69, %66
  %72 = and i64 %4, 8192, !dbg !201
  %73 = icmp eq i64 %72, 0, !dbg !204
  br i1 %73, label %76, label %74, !dbg !205

74:                                               ; preds = %71
  %75 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 2, !dbg !206
  store i8 49, ptr %75, align 1, !dbg !209, !tbaa !196, !alias.scope !210
  br label %76, !dbg !211

76:                                               ; preds = %74, %71
  %77 = and i64 %4, 16384, !dbg !201
  %78 = icmp eq i64 %77, 0, !dbg !204
  br i1 %78, label %81, label %79, !dbg !205

79:                                               ; preds = %76
  %80 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %0, i64 0, i32 2, i64 1, !dbg !206
  store i8 49, ptr %80, align 2, !dbg !209, !tbaa !196, !alias.scope !210
  br label %81, !dbg !211

81:                                               ; preds = %79, %76
  %82 = icmp ult i32 %3, 32768, !dbg !204
  br i1 %82, label %84, label %83, !dbg !205

83:                                               ; preds = %81
  store i8 49, ptr %5, align 1, !dbg !209, !tbaa !196, !alias.scope !210
  br label %84, !dbg !211

84:                                               ; preds = %81, %83
  ret void, !dbg !212
}

; Function Attrs: mustprogress uwtable
define dso_local noundef zeroext i1 @_Z18bitset_from_stringRKNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #4 !dbg !213 {
  %2 = alloca %"class.std::__1::bitset.6", align 8
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %2) #14, !dbg !214
  call void @_ZNSt3__16bitsetILm16EEC2B8ne180100IcNS_11char_traitsIcEENS_9allocatorIcEEEERKNS_12basic_stringIT_T0_T1_EENSB_9size_typeESE_S8_S8_(ptr noundef nonnull align 8 dereferenceable(8) %2, ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef 0, i64 noundef -1, i8 noundef signext 48, i8 noundef signext 49), !dbg !215
  %3 = load i64, ptr %2, align 8, !dbg !216, !tbaa !221
  %4 = and i64 %3, 65535, !dbg !223
  %5 = icmp ne i64 %4, 0, !dbg !216
  %6 = icmp ne i64 %4, 65535, !dbg !224
  %7 = and i1 %5, %6, !dbg !224
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %2) #14, !dbg !225
  ret i1 %7, !dbg !226
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local void @_ZNSt3__16bitsetILm16EEC2B8ne180100IcNS_11char_traitsIcEENS_9allocatorIcEEEERKNS_12basic_stringIT_T0_T1_EENSB_9size_typeESE_S8_S8_(ptr noundef nonnull align 8 dereferenceable(8) %0, ptr noundef nonnull align 8 dereferenceable(24) %1, i64 noundef %2, i64 noundef %3, i8 noundef signext %4, i8 noundef signext %5) unnamed_addr #4 comdat align 2 !dbg !227 {
  store i64 0, ptr %0, align 8, !dbg !228, !tbaa !221
  %7 = load i8, ptr %1, align 8, !dbg !231
  %8 = and i8 %7, 1, !dbg !231
  %9 = icmp eq i8 %8, 0, !dbg !236
  %10 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 1, !dbg !237
  %11 = load i64, ptr %10, align 8, !dbg !237
  %12 = lshr i8 %7, 1, !dbg !237
  %13 = zext nneg i8 %12 to i64, !dbg !237
  %14 = select i1 %9, i64 %13, i64 %11, !dbg !237
  %15 = icmp ult i64 %14, %2, !dbg !238
  br i1 %15, label %16, label %17, !dbg !239

16:                                               ; preds = %6
  tail call void @_ZNSt3__120__throw_out_of_rangeB8ne180100EPKc(ptr noundef nonnull @.str.4) #16, !dbg !240
  unreachable, !dbg !240

17:                                               ; preds = %6
  %18 = sub i64 %14, %2, !dbg !241
  %19 = tail call i64 @llvm.umin.i64(i64 %18, i64 %3), !dbg !242
  %20 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__long", ptr %1, i64 0, i32 2, !dbg !243
  %21 = load ptr, ptr %20, align 8, !dbg !243
  %22 = getelementptr inbounds %"struct.std::__1::basic_string<char>::__short", ptr %1, i64 0, i32 2, !dbg !243
  %23 = select i1 %9, ptr %22, ptr %21, !dbg !243
  %24 = getelementptr inbounds i8, ptr %23, i64 %2, !dbg !248
  %25 = icmp eq i64 %19, 0, !dbg !249
  br i1 %25, label %137, label %36, !dbg !252

26:                                               ; preds = %36
  %27 = add nuw i64 %37, 1, !dbg !253
  %28 = icmp eq i64 %27, %19, !dbg !249
  br i1 %28, label %29, label %36, !dbg !252, !llvm.loop !254

29:                                               ; preds = %26
  %30 = tail call i64 @llvm.umin.i64(i64 %19, i64 16), !dbg !256
  %31 = getelementptr i8, ptr %24, i64 %30
  %32 = and i64 %30, 3, !dbg !257
  %33 = icmp ult i64 %19, 4, !dbg !257
  br i1 %33, label %90, label %34, !dbg !257

34:                                               ; preds = %29
  %35 = and i64 %30, 28, !dbg !257
  br label %44, !dbg !257

36:                                               ; preds = %17, %26
  %37 = phi i64 [ %27, %26 ], [ 0, %17 ]
  %38 = getelementptr inbounds i8, ptr %24, i64 %37, !dbg !258
  %39 = load i8, ptr %38, align 1, !dbg !262, !tbaa !196
  %40 = icmp eq i8 %39, %4, !dbg !263
  %41 = icmp eq i8 %39, %5
  %42 = or i1 %40, %41, !dbg !266
  br i1 %42, label %26, label %43, !dbg !266

43:                                               ; preds = %36
  tail call void @_ZNSt3__124__throw_invalid_argumentB8ne180100EPKc(ptr noundef nonnull @.str.5) #16, !dbg !267
  unreachable, !dbg !267

44:                                               ; preds = %44, %34
  %45 = phi i64 [ 0, %34 ], [ %87, %44 ]
  %46 = phi i64 [ 0, %34 ], [ %86, %44 ]
  %47 = phi i64 [ 0, %34 ], [ %88, %44 ]
  %48 = xor i64 %45, -1, !dbg !268
  %49 = getelementptr i8, ptr %31, i64 %48, !dbg !269
  %50 = load i8, ptr %49, align 1, !dbg !271, !tbaa !196
  %51 = icmp eq i8 %50, %5, !dbg !272
  %52 = shl nuw i64 1, %45, !dbg !274
  %53 = xor i64 %52, -1, !dbg !279
  %54 = and i64 %46, %53, !dbg !279
  %55 = or i64 %46, %52, !dbg !279
  %56 = select i1 %51, i64 %55, i64 %54, !dbg !279
  store i64 %56, ptr %0, align 8, !dbg !282, !tbaa !35
  %57 = or disjoint i64 %45, 1, !dbg !283
  %58 = xor i64 %45, -2, !dbg !268
  %59 = getelementptr i8, ptr %31, i64 %58, !dbg !269
  %60 = load i8, ptr %59, align 1, !dbg !271, !tbaa !196
  %61 = icmp eq i8 %60, %5, !dbg !272
  %62 = shl nuw i64 1, %57, !dbg !274
  %63 = xor i64 %62, -1, !dbg !279
  %64 = and i64 %56, %63, !dbg !279
  %65 = or i64 %56, %62, !dbg !279
  %66 = select i1 %61, i64 %65, i64 %64, !dbg !279
  store i64 %66, ptr %0, align 8, !dbg !282, !tbaa !35
  %67 = or disjoint i64 %45, 2, !dbg !283
  %68 = xor i64 %45, -3, !dbg !268
  %69 = getelementptr i8, ptr %31, i64 %68, !dbg !269
  %70 = load i8, ptr %69, align 1, !dbg !271, !tbaa !196
  %71 = icmp eq i8 %70, %5, !dbg !272
  %72 = shl nuw i64 1, %67, !dbg !274
  %73 = xor i64 %72, -1, !dbg !279
  %74 = and i64 %66, %73, !dbg !279
  %75 = or i64 %66, %72, !dbg !279
  %76 = select i1 %71, i64 %75, i64 %74, !dbg !279
  store i64 %76, ptr %0, align 8, !dbg !282, !tbaa !35
  %77 = or disjoint i64 %45, 3, !dbg !283
  %78 = xor i64 %45, -4, !dbg !268
  %79 = getelementptr i8, ptr %31, i64 %78, !dbg !269
  %80 = load i8, ptr %79, align 1, !dbg !271, !tbaa !196
  %81 = icmp eq i8 %80, %5, !dbg !272
  %82 = shl nuw i64 1, %77, !dbg !274
  %83 = xor i64 %82, -1, !dbg !279
  %84 = and i64 %76, %83, !dbg !279
  %85 = or i64 %76, %82, !dbg !279
  %86 = select i1 %81, i64 %85, i64 %84, !dbg !279
  store i64 %86, ptr %0, align 8, !dbg !282, !tbaa !35
  %87 = add nuw nsw i64 %45, 4, !dbg !283
  %88 = add i64 %47, 4, !dbg !257
  %89 = icmp eq i64 %88, %35, !dbg !257
  br i1 %89, label %90, label %44, !dbg !257, !llvm.loop !284

90:                                               ; preds = %44, %29
  %91 = phi i64 [ undef, %29 ], [ %86, %44 ]
  %92 = phi i64 [ 0, %29 ], [ %87, %44 ]
  %93 = phi i64 [ 0, %29 ], [ %86, %44 ]
  %94 = icmp eq i64 %32, 0, !dbg !257
  br i1 %94, label %111, label %95, !dbg !257

95:                                               ; preds = %90, %95
  %96 = phi i64 [ %108, %95 ], [ %92, %90 ]
  %97 = phi i64 [ %107, %95 ], [ %93, %90 ]
  %98 = phi i64 [ %109, %95 ], [ 0, %90 ]
  %99 = xor i64 %96, -1, !dbg !268
  %100 = getelementptr i8, ptr %31, i64 %99, !dbg !269
  %101 = load i8, ptr %100, align 1, !dbg !271, !tbaa !196
  %102 = icmp eq i8 %101, %5, !dbg !272
  %103 = shl nuw i64 1, %96, !dbg !274
  %104 = xor i64 %103, -1, !dbg !279
  %105 = and i64 %97, %104, !dbg !279
  %106 = or i64 %97, %103, !dbg !279
  %107 = select i1 %102, i64 %106, i64 %105, !dbg !279
  store i64 %107, ptr %0, align 8, !dbg !282, !tbaa !35
  %108 = add nuw nsw i64 %96, 1, !dbg !283
  %109 = add i64 %98, 1, !dbg !257
  %110 = icmp eq i64 %109, %32, !dbg !257
  br i1 %110, label %111, label %95, !dbg !257, !llvm.loop !286

111:                                              ; preds = %95, %90
  %112 = phi i64 [ %91, %90 ], [ %107, %95 ], !dbg !279
  %113 = icmp ugt i64 %19, 15, !dbg !288
  br i1 %113, label %146, label %114, !dbg !293

114:                                              ; preds = %111
  %115 = sub nuw nsw i64 16, %30, !dbg !294
  %116 = sub nuw nsw i64 64, %30, !dbg !297
  %117 = tail call i64 @llvm.umin.i64(i64 %116, i64 %115), !dbg !300
  %118 = shl nsw i64 -1, %30, !dbg !301
  %119 = sub nuw nsw i64 %116, %117, !dbg !302
  %120 = lshr i64 -1, %119, !dbg !303
  %121 = and i64 %120, %118, !dbg !304
  %122 = xor i64 %121, -1, !dbg !305
  %123 = and i64 %112, %122, !dbg !306
  store i64 %123, ptr %0, align 8, !dbg !306, !tbaa !35
  %124 = sub nsw i64 %115, %117, !dbg !307
  %125 = getelementptr inbounds i64, ptr %0, i64 1, !dbg !308
  %126 = lshr i64 %124, 6, !dbg !309
  %127 = icmp ult i64 %124, 64, !dbg !310
  br i1 %127, label %130, label %128, !dbg !315

128:                                              ; preds = %114
  %129 = shl nuw nsw i64 %126, 3, !dbg !315
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %125, i8 0, i64 %129, i1 false), !dbg !316, !tbaa !35
  br label %130, !dbg !317

130:                                              ; preds = %128, %114
  %131 = and i64 %124, 63, !dbg !317
  %132 = icmp eq i64 %131, 0, !dbg !317
  br i1 %132, label %146, label %133, !dbg !318

133:                                              ; preds = %130
  %134 = getelementptr inbounds i64, ptr %125, i64 %126
  %135 = load i64, ptr %134, align 8, !dbg !319, !tbaa !35
  %136 = sub nuw nsw i64 64, %131, !dbg !320
  br label %137, !dbg !318

137:                                              ; preds = %133, %17
  %138 = phi i64 [ %135, %133 ], [ 0, %17 ], !dbg !319
  %139 = phi i64 [ %136, %133 ], [ 48, %17 ]
  %140 = phi ptr [ %125, %133 ], [ %0, %17 ]
  %141 = phi i64 [ %126, %133 ], [ 0, %17 ]
  %142 = getelementptr inbounds i64, ptr %140, i64 %141, !dbg !321
  %143 = lshr i64 -1, %139, !dbg !322
  %144 = xor i64 %143, -1, !dbg !323
  %145 = and i64 %138, %144, !dbg !319
  store i64 %145, ptr %142, align 8, !dbg !319, !tbaa !35
  br label %146, !dbg !324

146:                                              ; preds = %111, %130, %137
  ret void, !dbg !325
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local noundef i64 @_Z18bitset_shift_countji(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 personality ptr @__gxx_personality_v0 !dbg !326 {
  %3 = alloca %"class.std::__1::bitset.8", align 8
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %3) #14, !dbg !327
  %4 = zext i32 %0 to i64, !dbg !328
  store i64 %4, ptr %3, align 8, !dbg !329, !tbaa !35
  %5 = getelementptr inbounds i8, ptr %3, i64 8, !dbg !329
  store i64 0, ptr %5, align 8, !dbg !329, !tbaa !35
  %6 = sext i32 %1 to i64, !dbg !334
  %7 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt3__16bitsetILm128EElSB8ne180100Em(ptr noundef nonnull align 8 dereferenceable(16) %3, i64 noundef %6) #14, !dbg !335
  %8 = load i64, ptr %3, align 8, !dbg !336, !tbaa !35
  %9 = call i64 @llvm.ctpop.i64(i64 %8), !dbg !345, !range !99
  %10 = load i64, ptr %5, align 8, !dbg !336
  %11 = call i64 @llvm.ctpop.i64(i64 %10), !dbg !345, !range !99
  %12 = add nuw nsw i64 %11, %9, !dbg !347
  %13 = or i64 %8, %10, !dbg !348
  %14 = icmp eq i64 %13, 0, !dbg !348
  %15 = zext i1 %14 to i64
  %16 = add nuw nsw i64 %12, %15, !dbg !351
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3) #14, !dbg !352
  ret i64 %16, !dbg !353
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt3__16bitsetILm128EElSB8ne180100Em(ptr noundef nonnull align 8 dereferenceable(16) %0, i64 noundef %1) local_unnamed_addr #2 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !354 {
  %3 = alloca %"class.std::__1::__bit_iterator.17", align 8
  %4 = alloca %"class.std::__1::__bit_iterator.17", align 8
  %5 = alloca %"class.std::__1::__bit_iterator.17", align 8
  %6 = alloca %"class.std::__1::__bit_iterator.17", align 8
  %7 = tail call i64 @llvm.umin.i64(i64 %1, i64 128), !dbg !355
  %8 = sub nuw nsw i64 128, %7, !dbg !356
  %9 = lshr i64 %8, 6, !dbg !357
  %10 = trunc i64 %8 to i32, !dbg !360
  %11 = and i32 %10, 63, !dbg !360
  %12 = getelementptr inbounds i64, ptr %0, i64 2, !dbg !361
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %6) #14, !dbg !363
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %3), !dbg !364
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %4), !dbg !364
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %5), !dbg !364
  %13 = icmp eq i32 %11, 0, !dbg !367
  br i1 %13, label %14, label %36, !dbg !368

14:                                               ; preds = %2
  %15 = icmp ult i64 %1, 128, !dbg !369
  br i1 %15, label %16, label %41, !dbg !372

16:                                               ; preds = %14
  %17 = sub nsw i64 0, %9, !dbg !373
  %18 = getelementptr inbounds i64, ptr %12, i64 %17, !dbg !373
  %19 = icmp ugt i64 %1, 64, !dbg !374
  br i1 %19, label %22, label %20, !dbg !395

20:                                               ; preds = %16
  %21 = shl nuw nsw i64 %9, 3, !dbg !396
  tail call void @llvm.memmove.p0.p0.i64(ptr nonnull align 8 %18, ptr nonnull align 8 %0, i64 %21, i1 false), !dbg !397, !noalias !398
  br label %22, !dbg !403

22:                                               ; preds = %20, %16
  %23 = and i64 %8, 63, !dbg !404
  %24 = icmp eq i64 %23, 0, !dbg !405
  br i1 %24, label %41, label %25, !dbg !406

25:                                               ; preds = %22
  %26 = sub nuw nsw i64 64, %23, !dbg !407
  %27 = shl nsw i64 -1, %26, !dbg !408
  %28 = getelementptr inbounds i64, ptr %0, i64 -1, !dbg !409
  %29 = load i64, ptr %28, align 8, !dbg !410, !tbaa !35, !noalias !398
  %30 = and i64 %29, %27, !dbg !411
  %31 = xor i64 %27, -1, !dbg !412
  %32 = getelementptr inbounds i64, ptr %18, i64 -1, !dbg !413
  %33 = load i64, ptr %32, align 8, !dbg !414, !tbaa !35, !noalias !398
  %34 = and i64 %33, %31, !dbg !414
  %35 = or disjoint i64 %34, %30, !dbg !415
  store i64 %35, ptr %32, align 8, !dbg !415, !tbaa !35, !noalias !398
  br label %41, !dbg !416

36:                                               ; preds = %2
  %37 = getelementptr inbounds i64, ptr %0, i64 %9, !dbg !417
  store ptr %0, ptr %3, align 8, !dbg !418, !tbaa !421, !noalias !423
  %38 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %3, i64 0, i32 1, !dbg !424
  store i32 0, ptr %38, align 8, !dbg !424, !tbaa !425, !noalias !423
  store ptr %37, ptr %4, align 8, !dbg !426, !tbaa !421, !noalias !423
  %39 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %4, i64 0, i32 1, !dbg !428
  store i32 %11, ptr %39, align 8, !dbg !428, !tbaa !425, !noalias !423
  store ptr %12, ptr %5, align 8, !dbg !429, !tbaa !421, !noalias !423
  %40 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %5, i64 0, i32 1, !dbg !431
  store i32 0, ptr %40, align 8, !dbg !431, !tbaa !425, !noalias !423
  invoke void @_ZNSt3__125__copy_backward_unalignedB8ne180100INS_8__bitsetILm2ELm128EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_(ptr dead_on_unwind nonnull writable sret(%"class.std::__1::__bit_iterator.17") align 8 %6, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5)
          to label %41 unwind label %59, !dbg !432

41:                                               ; preds = %14, %22, %25, %36
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3), !dbg !433
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %4), !dbg !433
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %5), !dbg !433
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %6) #14, !dbg !363
  %42 = icmp eq i64 %1, 0, !dbg !434
  br i1 %42, label %58, label %43, !dbg !437

43:                                               ; preds = %41
  %44 = lshr i64 %7, 6, !dbg !438
  %45 = icmp ult i64 %1, 64, !dbg !441
  br i1 %45, label %48, label %46, !dbg !444

46:                                               ; preds = %43
  %47 = shl nuw nsw i64 %44, 3, !dbg !444
  call void @llvm.memset.p0.i64(ptr nonnull align 8 %0, i8 0, i64 %47, i1 false), !dbg !445, !tbaa !35
  br label %48, !dbg !446

48:                                               ; preds = %46, %43
  %49 = and i64 %7, 63, !dbg !446
  %50 = icmp eq i64 %49, 0, !dbg !446
  br i1 %50, label %58, label %51, !dbg !447

51:                                               ; preds = %48
  %52 = getelementptr inbounds i64, ptr %0, i64 %44, !dbg !448
  %53 = sub nuw nsw i64 64, %49, !dbg !449
  %54 = lshr i64 -1, %53, !dbg !450
  %55 = xor i64 %54, -1, !dbg !451
  %56 = load i64, ptr %52, align 8, !dbg !452, !tbaa !35
  %57 = and i64 %56, %55, !dbg !452
  store i64 %57, ptr %52, align 8, !dbg !452, !tbaa !35
  br label %58, !dbg !453

58:                                               ; preds = %51, %48, %41
  ret ptr %0, !dbg !454

59:                                               ; preds = %36
  %60 = landingpad { ptr, i32 }
          catch ptr null, !dbg !355
  %61 = extractvalue { ptr, i32 } %60, 0, !dbg !355
  call void @__clang_call_terminate(ptr %61) #15, !dbg !355
  unreachable, !dbg !355
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #5

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_out_of_rangeB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #6 comdat personality ptr @__gxx_personality_v0 !dbg !455 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #14, !dbg !457
  invoke void @_ZNSt12out_of_rangeC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !458

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12out_of_range, ptr nonnull @_ZNSt12out_of_rangeD1Ev) #16, !dbg !457
  unreachable, !dbg !457

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !459
  tail call void @__cxa_free_exception(ptr %2) #14, !dbg !457
  resume { ptr, i32 } %5, !dbg !457
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12out_of_rangeC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #4 comdat align 2 !dbg !460 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !461
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12out_of_range, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !462, !tbaa !463
  ret void, !dbg !465
}

declare i32 @__gxx_personality_v0(...)

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12out_of_rangeD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #7

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #8

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #9 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #14
  tail call void @_ZSt9terminatev() #15
  unreachable
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #10

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__125__copy_backward_unalignedB8ne180100INS_8__bitsetILm1ELm32EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_(ptr dead_on_unwind noalias writable sret(%"class.std::__1::__bit_iterator.10") align 8 %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #4 comdat !dbg !466 {
  %5 = load ptr, ptr %2, align 8, !dbg !467, !tbaa !121
  %6 = load ptr, ptr %1, align 8, !dbg !470, !tbaa !121
  %7 = ptrtoint ptr %5 to i64, !dbg !471
  %8 = ptrtoint ptr %6 to i64, !dbg !471
  %9 = sub i64 %7, %8, !dbg !471
  %10 = shl nsw i64 %9, 3, !dbg !472
  %11 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %2, i64 0, i32 1, !dbg !473
  %12 = load i32, ptr %11, align 8, !dbg !473, !tbaa !129
  %13 = zext i32 %12 to i64, !dbg !474
  %14 = add nsw i64 %10, %13, !dbg !475
  %15 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %1, i64 0, i32 1, !dbg !476
  %16 = load i32, ptr %15, align 8, !dbg !476, !tbaa !129
  %17 = zext i32 %16 to i64, !dbg !477
  %18 = sub i64 %14, %17, !dbg !478
  %19 = icmp sgt i64 %18, 0, !dbg !479
  br i1 %19, label %23, label %20, !dbg !480

20:                                               ; preds = %4
  %21 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %3, i64 0, i32 1
  %22 = load i32, ptr %21, align 8, !dbg !481, !tbaa !129
  br label %196, !dbg !480

23:                                               ; preds = %4
  %24 = icmp eq i32 %12, 0, !dbg !483
  br i1 %24, label %25, label %28, !dbg !484

25:                                               ; preds = %23
  %26 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %3, i64 0, i32 1
  %27 = load i32, ptr %26, align 8, !dbg !485, !tbaa !129
  br label %92, !dbg !484

28:                                               ; preds = %23
  %29 = tail call i64 @llvm.umin.i64(i64 %18, i64 %13), !dbg !486
  %30 = sub nsw i64 %18, %29, !dbg !487
  %31 = sub i32 64, %12, !dbg !488
  %32 = sub nsw i64 %13, %29, !dbg !489
  %33 = shl nsw i64 -1, %32, !dbg !490
  %34 = zext nneg i32 %31 to i64, !dbg !491
  %35 = lshr i64 -1, %34, !dbg !491
  %36 = and i64 %33, %35, !dbg !492
  %37 = load i64, ptr %5, align 8, !dbg !493, !tbaa !35
  %38 = and i64 %36, %37, !dbg !494
  %39 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %3, i64 0, i32 1, !dbg !495
  %40 = load i32, ptr %39, align 8, !dbg !495, !tbaa !129
  %41 = zext i32 %40 to i64, !dbg !496
  %42 = tail call i64 @llvm.umin.i64(i64 %29, i64 %41), !dbg !497
  %43 = icmp eq i32 %40, 0, !dbg !498
  br i1 %43, label %68, label %44, !dbg !499

44:                                               ; preds = %28
  %45 = sub i32 64, %40, !dbg !500
  %46 = sub nsw i64 %41, %42, !dbg !501
  %47 = shl nsw i64 -1, %46, !dbg !502
  %48 = zext nneg i32 %45 to i64, !dbg !503
  %49 = lshr i64 -1, %48, !dbg !503
  %50 = and i64 %47, %49, !dbg !504
  %51 = xor i64 %50, -1, !dbg !505
  %52 = load ptr, ptr %3, align 8, !dbg !506, !tbaa !121
  %53 = load i64, ptr %52, align 8, !dbg !507, !tbaa !35
  %54 = and i64 %53, %51, !dbg !507
  %55 = icmp ugt i32 %40, %12, !dbg !508
  %56 = sub i32 %12, %40, !dbg !509
  %57 = zext nneg i32 %56 to i64, !dbg !509
  %58 = lshr i64 %38, %57, !dbg !509
  %59 = sub i32 %40, %12, !dbg !509
  %60 = zext nneg i32 %59 to i64, !dbg !509
  %61 = shl i64 %38, %60, !dbg !509
  %62 = select i1 %55, i64 %61, i64 %58, !dbg !509
  %63 = or i64 %54, %62, !dbg !510
  store i64 %63, ptr %52, align 8, !dbg !510, !tbaa !35
  %64 = trunc i64 %42 to i32, !dbg !511
  %65 = sub i32 %40, %64, !dbg !511
  %66 = and i32 %65, 63, !dbg !511
  store i32 %66, ptr %39, align 8, !dbg !512, !tbaa !129
  %67 = sub nsw i64 %29, %42, !dbg !513
  br label %68, !dbg !514

68:                                               ; preds = %44, %28
  %69 = phi i32 [ 0, %28 ], [ %66, %44 ]
  %70 = phi i64 [ %29, %28 ], [ %67, %44 ], !dbg !510
  %71 = icmp sgt i64 %70, 0, !dbg !515
  br i1 %71, label %72, label %92, !dbg !516

72:                                               ; preds = %68
  %73 = load ptr, ptr %3, align 8, !dbg !517, !tbaa !121
  %74 = getelementptr inbounds i64, ptr %73, i64 -1, !dbg !517
  store ptr %74, ptr %3, align 8, !dbg !517, !tbaa !121
  %75 = trunc i64 %70 to i32, !dbg !518
  %76 = sub i32 0, %75, !dbg !518
  %77 = and i32 %76, 63, !dbg !518
  store i32 %77, ptr %39, align 8, !dbg !519, !tbaa !129
  %78 = zext nneg i32 %77 to i64, !dbg !520
  %79 = shl nsw i64 -1, %78, !dbg !520
  %80 = xor i64 %79, -1, !dbg !521
  %81 = load i64, ptr %74, align 8, !dbg !522, !tbaa !35
  %82 = and i64 %81, %80, !dbg !522
  %83 = add nuw nsw i64 %70, %42, !dbg !523
  %84 = load i32, ptr %11, align 8, !dbg !524, !tbaa !129
  %85 = trunc i64 %83 to i32, !dbg !524
  %86 = sub i32 %84, %85, !dbg !524
  store i32 %86, ptr %11, align 8, !dbg !524, !tbaa !129
  %87 = load i32, ptr %39, align 8, !dbg !525, !tbaa !129
  %88 = sub i32 %87, %86, !dbg !526
  %89 = zext nneg i32 %88 to i64, !dbg !527
  %90 = shl i64 %38, %89, !dbg !527
  %91 = or i64 %90, %82, !dbg !528
  store i64 %91, ptr %74, align 8, !dbg !528, !tbaa !35
  br label %92, !dbg !529

92:                                               ; preds = %25, %68, %72
  %93 = phi i32 [ %27, %25 ], [ %87, %72 ], [ %69, %68 ], !dbg !485
  %94 = phi i64 [ %18, %25 ], [ %30, %72 ], [ %30, %68 ], !dbg !510
  %95 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %3, i64 0, i32 1, !dbg !485
  %96 = sub i32 64, %93, !dbg !530
  %97 = zext i32 %96 to i64, !dbg !531
  %98 = lshr i64 -1, %97, !dbg !531
  %99 = icmp sgt i64 %94, 63, !dbg !532
  br i1 %99, label %100, label %156, !dbg !533

100:                                              ; preds = %92
  %101 = xor i64 %98, -1
  %102 = zext nneg i32 %93 to i64
  %103 = add nsw i64 %94, -64, !dbg !533
  %104 = and i64 %103, 64, !dbg !533
  %105 = icmp eq i64 %104, 0, !dbg !533
  br i1 %105, label %106, label %121, !dbg !533

106:                                              ; preds = %100
  %107 = load ptr, ptr %2, align 8, !dbg !534, !tbaa !121
  %108 = getelementptr inbounds i64, ptr %107, i64 -1, !dbg !534
  store ptr %108, ptr %2, align 8, !dbg !534, !tbaa !121
  %109 = load i64, ptr %108, align 8, !dbg !535, !tbaa !35
  %110 = load ptr, ptr %3, align 8, !dbg !536, !tbaa !121
  %111 = load i64, ptr %110, align 8, !dbg !537, !tbaa !35
  %112 = and i64 %111, %101, !dbg !537
  %113 = lshr i64 %109, %97, !dbg !538
  %114 = or i64 %112, %113, !dbg !539
  store i64 %114, ptr %110, align 8, !dbg !539, !tbaa !35
  %115 = getelementptr inbounds i64, ptr %110, i64 -1, !dbg !540
  store ptr %115, ptr %3, align 8, !dbg !540, !tbaa !121
  %116 = load i64, ptr %115, align 8, !dbg !541, !tbaa !35
  %117 = and i64 %116, %98, !dbg !541
  %118 = shl i64 %109, %102, !dbg !542
  %119 = or i64 %117, %118, !dbg !543
  store i64 %119, ptr %115, align 8, !dbg !543, !tbaa !35
  %120 = add nsw i64 %94, -64, !dbg !544
  br label %121, !dbg !533

121:                                              ; preds = %106, %100
  %122 = phi i64 [ %94, %100 ], [ %120, %106 ]
  %123 = phi i64 [ undef, %100 ], [ %120, %106 ]
  %124 = icmp ult i64 %103, 64, !dbg !533
  br i1 %124, label %156, label %125, !dbg !533

125:                                              ; preds = %121, %125
  %126 = phi i64 [ %153, %125 ], [ %122, %121 ]
  %127 = load ptr, ptr %2, align 8, !dbg !534, !tbaa !121
  %128 = getelementptr inbounds i64, ptr %127, i64 -1, !dbg !534
  store ptr %128, ptr %2, align 8, !dbg !534, !tbaa !121
  %129 = load i64, ptr %128, align 8, !dbg !535, !tbaa !35
  %130 = load ptr, ptr %3, align 8, !dbg !536, !tbaa !121
  %131 = load i64, ptr %130, align 8, !dbg !537, !tbaa !35
  %132 = and i64 %131, %101, !dbg !537
  %133 = lshr i64 %129, %97, !dbg !538
  %134 = or i64 %132, %133, !dbg !539
  store i64 %134, ptr %130, align 8, !dbg !539, !tbaa !35
  %135 = getelementptr inbounds i64, ptr %130, i64 -1, !dbg !540
  store ptr %135, ptr %3, align 8, !dbg !540, !tbaa !121
  %136 = load i64, ptr %135, align 8, !dbg !541, !tbaa !35
  %137 = and i64 %136, %98, !dbg !541
  %138 = shl i64 %129, %102, !dbg !542
  %139 = or i64 %137, %138, !dbg !543
  store i64 %139, ptr %135, align 8, !dbg !543, !tbaa !35
  %140 = load ptr, ptr %2, align 8, !dbg !534, !tbaa !121
  %141 = getelementptr inbounds i64, ptr %140, i64 -1, !dbg !534
  store ptr %141, ptr %2, align 8, !dbg !534, !tbaa !121
  %142 = load i64, ptr %141, align 8, !dbg !535, !tbaa !35
  %143 = load ptr, ptr %3, align 8, !dbg !536, !tbaa !121
  %144 = load i64, ptr %143, align 8, !dbg !537, !tbaa !35
  %145 = and i64 %144, %101, !dbg !537
  %146 = lshr i64 %142, %97, !dbg !538
  %147 = or i64 %145, %146, !dbg !539
  store i64 %147, ptr %143, align 8, !dbg !539, !tbaa !35
  %148 = getelementptr inbounds i64, ptr %143, i64 -1, !dbg !540
  store ptr %148, ptr %3, align 8, !dbg !540, !tbaa !121
  %149 = load i64, ptr %148, align 8, !dbg !541, !tbaa !35
  %150 = and i64 %149, %98, !dbg !541
  %151 = shl i64 %142, %102, !dbg !542
  %152 = or i64 %150, %151, !dbg !543
  store i64 %152, ptr %148, align 8, !dbg !543, !tbaa !35
  %153 = add nsw i64 %126, -128, !dbg !544
  %154 = add i64 %126, -192, !dbg !532
  %155 = icmp ult i64 %154, -128, !dbg !532
  br i1 %155, label %125, label %156, !dbg !533, !llvm.loop !545

156:                                              ; preds = %121, %125, %92
  %157 = phi i64 [ %94, %92 ], [ %123, %121 ], [ %153, %125 ], !dbg !510
  %158 = icmp sgt i64 %157, 0, !dbg !547
  br i1 %158, label %159, label %196, !dbg !548

159:                                              ; preds = %156
  %160 = sub nuw nsw i64 64, %157, !dbg !549
  %161 = shl nsw i64 -1, %160, !dbg !550
  %162 = load ptr, ptr %2, align 8, !dbg !551, !tbaa !121
  %163 = getelementptr inbounds i64, ptr %162, i64 -1, !dbg !551
  store ptr %163, ptr %2, align 8, !dbg !551, !tbaa !121
  %164 = load i64, ptr %163, align 8, !dbg !552, !tbaa !35
  %165 = and i64 %164, %161, !dbg !553
  %166 = zext i32 %93 to i64, !dbg !554
  %167 = tail call i64 @llvm.umin.i64(i64 %157, i64 %166), !dbg !555
  %168 = sub nsw i64 %166, %167, !dbg !556
  %169 = shl nsw i64 -1, %168, !dbg !557
  %170 = and i64 %169, %98, !dbg !558
  %171 = xor i64 %170, -1, !dbg !559
  %172 = load ptr, ptr %3, align 8, !dbg !560, !tbaa !121
  %173 = load i64, ptr %172, align 8, !dbg !561, !tbaa !35
  %174 = and i64 %173, %171, !dbg !561
  %175 = lshr i64 %165, %97, !dbg !562
  %176 = or i64 %174, %175, !dbg !563
  store i64 %176, ptr %172, align 8, !dbg !563, !tbaa !35
  %177 = trunc i64 %167 to i32, !dbg !564
  %178 = sub i32 %93, %177, !dbg !564
  %179 = and i32 %178, 63, !dbg !564
  store i32 %179, ptr %95, align 8, !dbg !565, !tbaa !129
  %180 = sub nsw i64 %157, %167, !dbg !566
  %181 = icmp sgt i64 %180, 0, !dbg !567
  br i1 %181, label %182, label %196, !dbg !568

182:                                              ; preds = %159
  %183 = getelementptr inbounds i64, ptr %172, i64 -1, !dbg !569
  store ptr %183, ptr %3, align 8, !dbg !569, !tbaa !121
  %184 = trunc i64 %180 to i32, !dbg !570
  %185 = sub nsw i32 0, %184, !dbg !570
  %186 = and i32 %185, 63, !dbg !570
  store i32 %186, ptr %95, align 8, !dbg !571, !tbaa !129
  %187 = zext nneg i32 %186 to i64, !dbg !572
  %188 = shl nsw i64 -1, %187, !dbg !572
  %189 = xor i64 %188, -1, !dbg !573
  %190 = load i64, ptr %183, align 8, !dbg !574, !tbaa !35
  %191 = and i64 %190, %189, !dbg !574
  %192 = add nuw nsw i64 %157, -64, !dbg !575
  %193 = add nsw i64 %192, %187, !dbg !576
  %194 = shl i64 %165, %193, !dbg !577
  %195 = or i64 %191, %194, !dbg !578
  store i64 %195, ptr %183, align 8, !dbg !578, !tbaa !35
  br label %196, !dbg !579

196:                                              ; preds = %20, %156, %182, %159
  %197 = phi i32 [ %22, %20 ], [ %93, %156 ], [ %186, %182 ], [ %179, %159 ], !dbg !481
  %198 = load ptr, ptr %3, align 8, !dbg !580, !tbaa !121
  store ptr %198, ptr %0, align 8, !dbg !581, !tbaa !121
  %199 = getelementptr inbounds %"class.std::__1::__bit_iterator.10", ptr %0, i64 0, i32 1, !dbg !582
  store i32 %197, ptr %199, align 8, !dbg !582, !tbaa !129
  ret void, !dbg !583
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr nocapture writeonly, ptr nocapture readonly, i64, i1 immarg) #11

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__124__throw_invalid_argumentB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #6 comdat personality ptr @__gxx_personality_v0 !dbg !584 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #14, !dbg !585
  invoke void @_ZNSt16invalid_argumentC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !586

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt16invalid_argument, ptr nonnull @_ZNSt16invalid_argumentD1Ev) #16, !dbg !585
  unreachable, !dbg !585

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !587
  tail call void @__cxa_free_exception(ptr %2) #14, !dbg !585
  resume { ptr, i32 } %5, !dbg !585
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt16invalid_argumentC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #4 comdat align 2 !dbg !588 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !589
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt16invalid_argument, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !590, !tbaa !463
  ret void, !dbg !591
}

; Function Attrs: nounwind
declare void @_ZNSt16invalid_argumentD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #7

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__125__copy_backward_unalignedB8ne180100INS_8__bitsetILm2ELm128EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_(ptr dead_on_unwind noalias writable sret(%"class.std::__1::__bit_iterator.17") align 8 %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #4 comdat !dbg !592 {
  %5 = load ptr, ptr %2, align 8, !dbg !593, !tbaa !421
  %6 = load ptr, ptr %1, align 8, !dbg !596, !tbaa !421
  %7 = ptrtoint ptr %5 to i64, !dbg !597
  %8 = ptrtoint ptr %6 to i64, !dbg !597
  %9 = sub i64 %7, %8, !dbg !597
  %10 = shl nsw i64 %9, 3, !dbg !598
  %11 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %2, i64 0, i32 1, !dbg !599
  %12 = load i32, ptr %11, align 8, !dbg !599, !tbaa !425
  %13 = zext i32 %12 to i64, !dbg !600
  %14 = add nsw i64 %10, %13, !dbg !601
  %15 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %1, i64 0, i32 1, !dbg !602
  %16 = load i32, ptr %15, align 8, !dbg !602, !tbaa !425
  %17 = zext i32 %16 to i64, !dbg !603
  %18 = sub i64 %14, %17, !dbg !604
  %19 = icmp sgt i64 %18, 0, !dbg !605
  br i1 %19, label %23, label %20, !dbg !606

20:                                               ; preds = %4
  %21 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %3, i64 0, i32 1
  %22 = load i32, ptr %21, align 8, !dbg !607, !tbaa !425
  br label %196, !dbg !606

23:                                               ; preds = %4
  %24 = icmp eq i32 %12, 0, !dbg !609
  br i1 %24, label %25, label %28, !dbg !610

25:                                               ; preds = %23
  %26 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %3, i64 0, i32 1
  %27 = load i32, ptr %26, align 8, !dbg !611, !tbaa !425
  br label %92, !dbg !610

28:                                               ; preds = %23
  %29 = tail call i64 @llvm.umin.i64(i64 %18, i64 %13), !dbg !612
  %30 = sub nsw i64 %18, %29, !dbg !613
  %31 = sub i32 64, %12, !dbg !614
  %32 = sub nsw i64 %13, %29, !dbg !615
  %33 = shl nsw i64 -1, %32, !dbg !616
  %34 = zext nneg i32 %31 to i64, !dbg !617
  %35 = lshr i64 -1, %34, !dbg !617
  %36 = and i64 %33, %35, !dbg !618
  %37 = load i64, ptr %5, align 8, !dbg !619, !tbaa !35
  %38 = and i64 %36, %37, !dbg !620
  %39 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %3, i64 0, i32 1, !dbg !621
  %40 = load i32, ptr %39, align 8, !dbg !621, !tbaa !425
  %41 = zext i32 %40 to i64, !dbg !622
  %42 = tail call i64 @llvm.umin.i64(i64 %29, i64 %41), !dbg !623
  %43 = icmp eq i32 %40, 0, !dbg !624
  br i1 %43, label %68, label %44, !dbg !625

44:                                               ; preds = %28
  %45 = sub i32 64, %40, !dbg !626
  %46 = sub nsw i64 %41, %42, !dbg !627
  %47 = shl nsw i64 -1, %46, !dbg !628
  %48 = zext nneg i32 %45 to i64, !dbg !629
  %49 = lshr i64 -1, %48, !dbg !629
  %50 = and i64 %47, %49, !dbg !630
  %51 = xor i64 %50, -1, !dbg !631
  %52 = load ptr, ptr %3, align 8, !dbg !632, !tbaa !421
  %53 = load i64, ptr %52, align 8, !dbg !633, !tbaa !35
  %54 = and i64 %53, %51, !dbg !633
  %55 = icmp ugt i32 %40, %12, !dbg !634
  %56 = sub i32 %12, %40, !dbg !635
  %57 = zext nneg i32 %56 to i64, !dbg !635
  %58 = lshr i64 %38, %57, !dbg !635
  %59 = sub i32 %40, %12, !dbg !635
  %60 = zext nneg i32 %59 to i64, !dbg !635
  %61 = shl i64 %38, %60, !dbg !635
  %62 = select i1 %55, i64 %61, i64 %58, !dbg !635
  %63 = or i64 %54, %62, !dbg !636
  store i64 %63, ptr %52, align 8, !dbg !636, !tbaa !35
  %64 = trunc i64 %42 to i32, !dbg !637
  %65 = sub i32 %40, %64, !dbg !637
  %66 = and i32 %65, 63, !dbg !637
  store i32 %66, ptr %39, align 8, !dbg !638, !tbaa !425
  %67 = sub nsw i64 %29, %42, !dbg !639
  br label %68, !dbg !640

68:                                               ; preds = %44, %28
  %69 = phi i32 [ 0, %28 ], [ %66, %44 ]
  %70 = phi i64 [ %29, %28 ], [ %67, %44 ], !dbg !636
  %71 = icmp sgt i64 %70, 0, !dbg !641
  br i1 %71, label %72, label %92, !dbg !642

72:                                               ; preds = %68
  %73 = load ptr, ptr %3, align 8, !dbg !643, !tbaa !421
  %74 = getelementptr inbounds i64, ptr %73, i64 -1, !dbg !643
  store ptr %74, ptr %3, align 8, !dbg !643, !tbaa !421
  %75 = trunc i64 %70 to i32, !dbg !644
  %76 = sub i32 0, %75, !dbg !644
  %77 = and i32 %76, 63, !dbg !644
  store i32 %77, ptr %39, align 8, !dbg !645, !tbaa !425
  %78 = zext nneg i32 %77 to i64, !dbg !646
  %79 = shl nsw i64 -1, %78, !dbg !646
  %80 = xor i64 %79, -1, !dbg !647
  %81 = load i64, ptr %74, align 8, !dbg !648, !tbaa !35
  %82 = and i64 %81, %80, !dbg !648
  %83 = add nuw nsw i64 %70, %42, !dbg !649
  %84 = load i32, ptr %11, align 8, !dbg !650, !tbaa !425
  %85 = trunc i64 %83 to i32, !dbg !650
  %86 = sub i32 %84, %85, !dbg !650
  store i32 %86, ptr %11, align 8, !dbg !650, !tbaa !425
  %87 = load i32, ptr %39, align 8, !dbg !651, !tbaa !425
  %88 = sub i32 %87, %86, !dbg !652
  %89 = zext nneg i32 %88 to i64, !dbg !653
  %90 = shl i64 %38, %89, !dbg !653
  %91 = or i64 %90, %82, !dbg !654
  store i64 %91, ptr %74, align 8, !dbg !654, !tbaa !35
  br label %92, !dbg !655

92:                                               ; preds = %25, %68, %72
  %93 = phi i32 [ %27, %25 ], [ %87, %72 ], [ %69, %68 ], !dbg !611
  %94 = phi i64 [ %18, %25 ], [ %30, %72 ], [ %30, %68 ], !dbg !636
  %95 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %3, i64 0, i32 1, !dbg !611
  %96 = sub i32 64, %93, !dbg !656
  %97 = zext i32 %96 to i64, !dbg !657
  %98 = lshr i64 -1, %97, !dbg !657
  %99 = icmp sgt i64 %94, 63, !dbg !658
  br i1 %99, label %100, label %156, !dbg !659

100:                                              ; preds = %92
  %101 = xor i64 %98, -1
  %102 = zext nneg i32 %93 to i64
  %103 = add nsw i64 %94, -64, !dbg !659
  %104 = and i64 %103, 64, !dbg !659
  %105 = icmp eq i64 %104, 0, !dbg !659
  br i1 %105, label %106, label %121, !dbg !659

106:                                              ; preds = %100
  %107 = load ptr, ptr %2, align 8, !dbg !660, !tbaa !421
  %108 = getelementptr inbounds i64, ptr %107, i64 -1, !dbg !660
  store ptr %108, ptr %2, align 8, !dbg !660, !tbaa !421
  %109 = load i64, ptr %108, align 8, !dbg !661, !tbaa !35
  %110 = load ptr, ptr %3, align 8, !dbg !662, !tbaa !421
  %111 = load i64, ptr %110, align 8, !dbg !663, !tbaa !35
  %112 = and i64 %111, %101, !dbg !663
  %113 = lshr i64 %109, %97, !dbg !664
  %114 = or i64 %112, %113, !dbg !665
  store i64 %114, ptr %110, align 8, !dbg !665, !tbaa !35
  %115 = getelementptr inbounds i64, ptr %110, i64 -1, !dbg !666
  store ptr %115, ptr %3, align 8, !dbg !666, !tbaa !421
  %116 = load i64, ptr %115, align 8, !dbg !667, !tbaa !35
  %117 = and i64 %116, %98, !dbg !667
  %118 = shl i64 %109, %102, !dbg !668
  %119 = or i64 %117, %118, !dbg !669
  store i64 %119, ptr %115, align 8, !dbg !669, !tbaa !35
  %120 = add nsw i64 %94, -64, !dbg !670
  br label %121, !dbg !659

121:                                              ; preds = %106, %100
  %122 = phi i64 [ %94, %100 ], [ %120, %106 ]
  %123 = phi i64 [ undef, %100 ], [ %120, %106 ]
  %124 = icmp ult i64 %103, 64, !dbg !659
  br i1 %124, label %156, label %125, !dbg !659

125:                                              ; preds = %121, %125
  %126 = phi i64 [ %153, %125 ], [ %122, %121 ]
  %127 = load ptr, ptr %2, align 8, !dbg !660, !tbaa !421
  %128 = getelementptr inbounds i64, ptr %127, i64 -1, !dbg !660
  store ptr %128, ptr %2, align 8, !dbg !660, !tbaa !421
  %129 = load i64, ptr %128, align 8, !dbg !661, !tbaa !35
  %130 = load ptr, ptr %3, align 8, !dbg !662, !tbaa !421
  %131 = load i64, ptr %130, align 8, !dbg !663, !tbaa !35
  %132 = and i64 %131, %101, !dbg !663
  %133 = lshr i64 %129, %97, !dbg !664
  %134 = or i64 %132, %133, !dbg !665
  store i64 %134, ptr %130, align 8, !dbg !665, !tbaa !35
  %135 = getelementptr inbounds i64, ptr %130, i64 -1, !dbg !666
  store ptr %135, ptr %3, align 8, !dbg !666, !tbaa !421
  %136 = load i64, ptr %135, align 8, !dbg !667, !tbaa !35
  %137 = and i64 %136, %98, !dbg !667
  %138 = shl i64 %129, %102, !dbg !668
  %139 = or i64 %137, %138, !dbg !669
  store i64 %139, ptr %135, align 8, !dbg !669, !tbaa !35
  %140 = load ptr, ptr %2, align 8, !dbg !660, !tbaa !421
  %141 = getelementptr inbounds i64, ptr %140, i64 -1, !dbg !660
  store ptr %141, ptr %2, align 8, !dbg !660, !tbaa !421
  %142 = load i64, ptr %141, align 8, !dbg !661, !tbaa !35
  %143 = load ptr, ptr %3, align 8, !dbg !662, !tbaa !421
  %144 = load i64, ptr %143, align 8, !dbg !663, !tbaa !35
  %145 = and i64 %144, %101, !dbg !663
  %146 = lshr i64 %142, %97, !dbg !664
  %147 = or i64 %145, %146, !dbg !665
  store i64 %147, ptr %143, align 8, !dbg !665, !tbaa !35
  %148 = getelementptr inbounds i64, ptr %143, i64 -1, !dbg !666
  store ptr %148, ptr %3, align 8, !dbg !666, !tbaa !421
  %149 = load i64, ptr %148, align 8, !dbg !667, !tbaa !35
  %150 = and i64 %149, %98, !dbg !667
  %151 = shl i64 %142, %102, !dbg !668
  %152 = or i64 %150, %151, !dbg !669
  store i64 %152, ptr %148, align 8, !dbg !669, !tbaa !35
  %153 = add nsw i64 %126, -128, !dbg !670
  %154 = add i64 %126, -192, !dbg !658
  %155 = icmp ult i64 %154, -128, !dbg !658
  br i1 %155, label %125, label %156, !dbg !659, !llvm.loop !671

156:                                              ; preds = %121, %125, %92
  %157 = phi i64 [ %94, %92 ], [ %123, %121 ], [ %153, %125 ], !dbg !636
  %158 = icmp sgt i64 %157, 0, !dbg !673
  br i1 %158, label %159, label %196, !dbg !674

159:                                              ; preds = %156
  %160 = sub nuw nsw i64 64, %157, !dbg !675
  %161 = shl nsw i64 -1, %160, !dbg !676
  %162 = load ptr, ptr %2, align 8, !dbg !677, !tbaa !421
  %163 = getelementptr inbounds i64, ptr %162, i64 -1, !dbg !677
  store ptr %163, ptr %2, align 8, !dbg !677, !tbaa !421
  %164 = load i64, ptr %163, align 8, !dbg !678, !tbaa !35
  %165 = and i64 %164, %161, !dbg !679
  %166 = zext i32 %93 to i64, !dbg !680
  %167 = tail call i64 @llvm.umin.i64(i64 %157, i64 %166), !dbg !681
  %168 = sub nsw i64 %166, %167, !dbg !682
  %169 = shl nsw i64 -1, %168, !dbg !683
  %170 = and i64 %169, %98, !dbg !684
  %171 = xor i64 %170, -1, !dbg !685
  %172 = load ptr, ptr %3, align 8, !dbg !686, !tbaa !421
  %173 = load i64, ptr %172, align 8, !dbg !687, !tbaa !35
  %174 = and i64 %173, %171, !dbg !687
  %175 = lshr i64 %165, %97, !dbg !688
  %176 = or i64 %174, %175, !dbg !689
  store i64 %176, ptr %172, align 8, !dbg !689, !tbaa !35
  %177 = trunc i64 %167 to i32, !dbg !690
  %178 = sub i32 %93, %177, !dbg !690
  %179 = and i32 %178, 63, !dbg !690
  store i32 %179, ptr %95, align 8, !dbg !691, !tbaa !425
  %180 = sub nsw i64 %157, %167, !dbg !692
  %181 = icmp sgt i64 %180, 0, !dbg !693
  br i1 %181, label %182, label %196, !dbg !694

182:                                              ; preds = %159
  %183 = getelementptr inbounds i64, ptr %172, i64 -1, !dbg !695
  store ptr %183, ptr %3, align 8, !dbg !695, !tbaa !421
  %184 = trunc i64 %180 to i32, !dbg !696
  %185 = sub nsw i32 0, %184, !dbg !696
  %186 = and i32 %185, 63, !dbg !696
  store i32 %186, ptr %95, align 8, !dbg !697, !tbaa !425
  %187 = zext nneg i32 %186 to i64, !dbg !698
  %188 = shl nsw i64 -1, %187, !dbg !698
  %189 = xor i64 %188, -1, !dbg !699
  %190 = load i64, ptr %183, align 8, !dbg !700, !tbaa !35
  %191 = and i64 %190, %189, !dbg !700
  %192 = add nuw nsw i64 %157, -64, !dbg !701
  %193 = add nsw i64 %192, %187, !dbg !702
  %194 = shl i64 %165, %193, !dbg !703
  %195 = or i64 %191, %194, !dbg !704
  store i64 %195, ptr %183, align 8, !dbg !704, !tbaa !35
  br label %196, !dbg !705

196:                                              ; preds = %20, %156, %182, %159
  %197 = phi i32 [ %22, %20 ], [ %93, %156 ], [ %186, %182 ], [ %179, %159 ], !dbg !607
  %198 = load ptr, ptr %3, align 8, !dbg !706, !tbaa !421
  store ptr %198, ptr %0, align 8, !dbg !707, !tbaa !421
  %199 = getelementptr inbounds %"class.std::__1::__bit_iterator.17", ptr %0, i64 0, i32 1, !dbg !708
  store i32 %197, ptr %199, align 8, !dbg !708, !tbaa !425
  ret void, !dbg !709
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #12

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #12

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <4 x i64> @llvm.masked.gather.v4i64.v4p0(<4 x ptr>, i32 immarg, <4 x i1>, <4 x i64>) #13

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v4i64(<4 x i64>) #12

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #6 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #12 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #13 = { nocallback nofree nosync nounwind willreturn memory(read) }
attributes #14 = { nounwind }
attributes #15 = { noreturn nounwind }
attributes #16 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s15_bitset_ops.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "bitset_sieve_count", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 3, scope: !8)
!12 = !DILocation(line: 241, column: 7, scope: !13, inlinedAt: !15)
!13 = distinct !DISubprogram(name: "__bitset", scope: !14, file: !14, line: 239, type: !9, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/bitset", directory: "")
!15 = distinct !DILocation(line: 619, column: 43, scope: !16, inlinedAt: !17)
!16 = distinct !DISubprogram(name: "bitset", scope: !14, file: !14, line: 619, type: !9, scopeLine: 619, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!17 = distinct !DILocation(line: 6, column: 21, scope: !8)
!18 = !DILocation(line: 7, column: 7, scope: !8)
!19 = !DILocation(line: 8, column: 25, scope: !8)
!20 = !DILocation(line: 8, column: 3, scope: !8)
!21 = !DILocation(line: 12, column: 21, scope: !8)
!22 = !DILocation(line: 12, column: 3, scope: !8)
!23 = !DILocation(line: 200, column: 45, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__make_ref", scope: !14, file: !14, line: 199, type: !9, scopeLine: 199, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = distinct !DILocation(line: 683, column: 103, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "operator[]", scope: !14, file: !14, line: 683, type: !9, scopeLine: 683, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = distinct !DILocation(line: 891, column: 10, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "test", scope: !14, file: !14, line: 887, type: !9, scopeLine: 887, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = distinct !DILocation(line: 12, column: 52, scope: !8)
!30 = !DILocation(line: 200, column: 91, scope: !24, inlinedAt: !25)
!31 = !DILocation(line: 158, column: 30, scope: !32, inlinedAt: !34)
!32 = distinct !DISubprogram(name: "operator bool", scope: !33, file: !33, line: 157, type: !9, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__bit_reference", directory: "")
!34 = distinct !DILocation(line: 891, column: 10, scope: !28, inlinedAt: !29)
!35 = !{!36, !36, i64 0}
!36 = !{!"long", !37, i64 0}
!37 = !{!"omnipotent char", !38, i64 0}
!38 = !{!"Simple C++ TBAA"}
!39 = !DILocation(line: 12, column: 41, scope: !8)
!40 = !DILocation(line: 12, column: 38, scope: !8)
!41 = distinct !{!41, !22, !42, !43, !44, !45}
!42 = !DILocation(line: 12, column: 84, scope: !8)
!43 = !{!"llvm.loop.mustprogress"}
!44 = !{!"llvm.loop.isvectorized", i32 1}
!45 = !{!"llvm.loop.unroll.runtime.disable"}
!46 = !DILocation(line: 197, column: 39, scope: !47, inlinedAt: !48)
!47 = distinct !DISubprogram(name: "__make_ref", scope: !14, file: !14, line: 196, type: !9, scopeLine: 196, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!48 = distinct !DILocation(line: 685, column: 103, scope: !49, inlinedAt: !50)
!49 = distinct !DISubprogram(name: "operator[]", scope: !14, file: !14, line: 685, type: !9, scopeLine: 685, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!50 = distinct !DILocation(line: 9, column: 10, scope: !8)
!51 = !DILocation(line: 197, column: 31, scope: !47, inlinedAt: !48)
!52 = !DILocation(line: 197, column: 85, scope: !47, inlinedAt: !48)
!53 = !DILocation(line: 197, column: 76, scope: !47, inlinedAt: !48)
!54 = !DILocation(line: 64, column: 30, scope: !55, inlinedAt: !56)
!55 = distinct !DISubprogram(name: "operator bool", scope: !33, file: !33, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!56 = distinct !DILocation(line: 9, column: 10, scope: !8)
!57 = !DILocation(line: 64, column: 38, scope: !55, inlinedAt: !56)
!58 = !DILocation(line: 9, column: 9, scope: !8)
!59 = !DILocation(line: 10, column: 7, scope: !8)
!60 = !DILocation(line: 197, column: 39, scope: !47, inlinedAt: !61)
!61 = distinct !DILocation(line: 685, column: 103, scope: !49, inlinedAt: !62)
!62 = distinct !DILocation(line: 782, column: 3, scope: !63, inlinedAt: !64)
!63 = distinct !DISubprogram(name: "set", scope: !14, file: !14, line: 778, type: !9, scopeLine: 778, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = distinct !DILocation(line: 10, column: 52, scope: !8)
!65 = !DILocation(line: 197, column: 31, scope: !47, inlinedAt: !61)
!66 = !DILocation(line: 197, column: 85, scope: !47, inlinedAt: !61)
!67 = !DILocation(line: 197, column: 76, scope: !47, inlinedAt: !61)
!68 = !DILocation(line: 72, column: 15, scope: !69, inlinedAt: !70)
!69 = distinct !DISubprogram(name: "operator=", scope: !33, file: !33, line: 70, type: !9, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = distinct !DILocation(line: 782, column: 18, scope: !63, inlinedAt: !64)
!71 = !DILocation(line: 0, scope: !69, inlinedAt: !70)
!72 = !DILocation(line: 10, column: 36, scope: !8)
!73 = !DILocation(line: 10, column: 29, scope: !8)
!74 = distinct !{!74, !59, !75, !43}
!75 = !DILocation(line: 10, column: 83, scope: !8)
!76 = !DILocation(line: 8, column: 30, scope: !8)
!77 = !DILocation(line: 8, column: 21, scope: !8)
!78 = distinct !{!78, !20, !75, !43}
!79 = !DILocation(line: 0, scope: !8)
!80 = !DILocation(line: 14, column: 1, scope: !8)
!81 = !DILocation(line: 13, column: 3, scope: !8)
!82 = !DILocation(line: 200, column: 37, scope: !24, inlinedAt: !25)
!83 = !DILocation(line: 12, column: 26, scope: !8)
!84 = distinct !{!84, !22, !42, !43, !45, !44}
!85 = distinct !DISubprogram(name: "bitset_popcount", scope: !1, file: !1, line: 16, type: !9, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!86 = !DILocation(line: 31, column: 10, scope: !87, inlinedAt: !89)
!87 = distinct !DISubprogram(name: "__libcpp_popcount", scope: !88, file: !88, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!88 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__bit/popcount.h", directory: "")
!89 = distinct !DILocation(line: 64, column: 12, scope: !90, inlinedAt: !92)
!90 = distinct !DISubprogram(name: "__count_bool<true, std::__1::__bitset<1UL, 64UL>, true>", scope: !91, file: !91, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/count.h", directory: "")
!92 = distinct !DILocation(line: 77, column: 12, scope: !93, inlinedAt: !94)
!93 = distinct !DISubprogram(name: "__count<std::__1::_ClassicAlgPolicy, std::__1::__bitset<1UL, 64UL>, true, bool, std::__1::__identity, 0>", scope: !91, file: !91, line: 75, type: !9, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = distinct !DILocation(line: 85, column: 10, scope: !95, inlinedAt: !96)
!95 = distinct !DISubprogram(name: "count<std::__1::__bit_iterator<std::__1::__bitset<1UL, 64UL>, true, 0UL>, bool>", scope: !91, file: !91, line: 83, type: !9, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!96 = distinct !DILocation(line: 868, column: 30, scope: !97, inlinedAt: !98)
!97 = distinct !DISubprogram(name: "count", scope: !14, file: !14, line: 867, type: !9, scopeLine: 867, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!98 = distinct !DILocation(line: 17, column: 29, scope: !85)
!99 = !{i64 0, i64 65}
!100 = !DILocation(line: 17, column: 3, scope: !85)
!101 = distinct !DISubprogram(name: "bitset_logic", scope: !1, file: !1, line: 20, type: !9, scopeLine: 20, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = !DILocation(line: 506, column: 12, scope: !103, inlinedAt: !104)
!103 = distinct !DISubprogram(name: "operator^=", scope: !14, file: !14, line: 505, type: !9, scopeLine: 505, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!104 = distinct !DILocation(line: 751, column: 9, scope: !105, inlinedAt: !106)
!105 = distinct !DISubprogram(name: "operator^=", scope: !14, file: !14, line: 750, type: !9, scopeLine: 750, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = distinct !DILocation(line: 940, column: 7, scope: !107, inlinedAt: !108)
!107 = distinct !DISubprogram(name: "operator^<32UL>", scope: !14, file: !14, line: 938, type: !9, scopeLine: 938, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!108 = distinct !DILocation(line: 22, column: 25, scope: !101)
!109 = !DILocation(line: 907, column: 16, scope: !110, inlinedAt: !111)
!110 = distinct !DISubprogram(name: "operator<<", scope: !14, file: !14, line: 906, type: !9, scopeLine: 906, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!111 = distinct !DILocation(line: 22, column: 30, scope: !101)
!112 = !DILocation(line: 758, column: 3, scope: !113, inlinedAt: !114)
!113 = distinct !DISubprogram(name: "operator<<=", scope: !14, file: !14, line: 756, type: !9, scopeLine: 756, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!114 = distinct !DILocation(line: 908, column: 7, scope: !110, inlinedAt: !111)
!115 = !DILocation(line: 476, column: 14, scope: !116, inlinedAt: !117)
!116 = distinct !DISubprogram(name: "copy_backward<std::__1::__bitset<1UL, 32UL>, false>", scope: !33, file: !33, line: 474, type: !9, scopeLine: 475, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = distinct !DILocation(line: 758, column: 3, scope: !113, inlinedAt: !114)
!118 = !DILocation(line: 874, column: 9, scope: !119, inlinedAt: !120)
!119 = distinct !DISubprogram(name: "__bit_iterator", scope: !33, file: !33, line: 873, type: !9, scopeLine: 875, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!120 = distinct !DILocation(line: 478, column: 41, scope: !116, inlinedAt: !117)
!121 = !{!122, !123, i64 0}
!122 = !{!"_ZTSNSt3__114__bit_iteratorINS_8__bitsetILm1ELm32EEELb0ELm0EEE", !123, i64 0, !124, i64 8}
!123 = !{!"any pointer", !37, i64 0}
!124 = !{!"int", !37, i64 0}
!125 = !{!126}
!126 = distinct !{!126, !127, !"_ZNSt3__113copy_backwardB8ne180100INS_8__bitsetILm1ELm32EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_: argument 0"}
!127 = distinct !{!127, !"_ZNSt3__113copy_backwardB8ne180100INS_8__bitsetILm1ELm32EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_"}
!128 = !DILocation(line: 875, column: 9, scope: !119, inlinedAt: !120)
!129 = !{!122, !124, i64 8}
!130 = !DILocation(line: 874, column: 9, scope: !119, inlinedAt: !131)
!131 = distinct !DILocation(line: 478, column: 50, scope: !116, inlinedAt: !117)
!132 = !DILocation(line: 875, column: 9, scope: !119, inlinedAt: !131)
!133 = !DILocation(line: 874, column: 9, scope: !119, inlinedAt: !134)
!134 = distinct !DILocation(line: 478, column: 58, scope: !116, inlinedAt: !117)
!135 = !DILocation(line: 875, column: 9, scope: !119, inlinedAt: !134)
!136 = !DILocation(line: 478, column: 10, scope: !116, inlinedAt: !117)
!137 = !DILocation(line: 757, column: 11, scope: !113, inlinedAt: !114)
!138 = !DILocation(line: 489, column: 76, scope: !139, inlinedAt: !140)
!139 = distinct !DISubprogram(name: "__bitset", scope: !14, file: !14, line: 487, type: !9, scopeLine: 489, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!140 = distinct !DILocation(line: 620, column: 86, scope: !141, inlinedAt: !142)
!141 = distinct !DISubprogram(name: "bitset", scope: !14, file: !14, line: 620, type: !9, scopeLine: 620, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!142 = distinct !DILocation(line: 21, column: 19, scope: !101)
!143 = !DILocation(line: 494, column: 12, scope: !144, inlinedAt: !145)
!144 = distinct !DISubprogram(name: "operator&=", scope: !14, file: !14, line: 493, type: !9, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!145 = distinct !DILocation(line: 737, column: 9, scope: !146, inlinedAt: !147)
!146 = distinct !DISubprogram(name: "operator&=", scope: !14, file: !14, line: 736, type: !9, scopeLine: 736, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!147 = distinct !DILocation(line: 924, column: 7, scope: !148, inlinedAt: !149)
!148 = distinct !DISubprogram(name: "operator&<32UL>", scope: !14, file: !14, line: 922, type: !9, scopeLine: 922, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = distinct !DILocation(line: 22, column: 15, scope: !101)
!150 = !DILocation(line: 909, column: 3, scope: !110, inlinedAt: !111)
!151 = !DILocation(line: 479, column: 1, scope: !116, inlinedAt: !117)
!152 = !DILocation(line: 213, column: 7, scope: !153, inlinedAt: !154)
!153 = distinct !DISubprogram(name: "fill_n<std::__1::__bitset<1UL, 32UL> >", scope: !33, file: !33, line: 212, type: !9, scopeLine: 212, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!154 = distinct !DILocation(line: 759, column: 3, scope: !113, inlinedAt: !114)
!155 = !DILocation(line: 71, column: 9, scope: !156, inlinedAt: !157)
!156 = distinct !DISubprogram(name: "operator=", scope: !33, file: !33, line: 70, type: !9, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!157 = distinct !DILocation(line: 820, column: 17, scope: !158, inlinedAt: !159)
!158 = distinct !DISubprogram(name: "flip", scope: !14, file: !14, line: 815, type: !9, scopeLine: 815, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!159 = distinct !DILocation(line: 23, column: 5, scope: !101)
!160 = !DILocation(line: 24, column: 3, scope: !101)
!161 = distinct !DISubprogram(name: "bitset_to_string", scope: !1, file: !1, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!162 = !DILocation(line: 489, column: 76, scope: !163, inlinedAt: !164)
!163 = distinct !DISubprogram(name: "__bitset", scope: !14, file: !14, line: 487, type: !9, scopeLine: 489, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!164 = distinct !DILocation(line: 620, column: 86, scope: !165, inlinedAt: !166)
!165 = distinct !DISubprogram(name: "bitset", scope: !14, file: !14, line: 620, type: !9, scopeLine: 620, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!166 = distinct !DILocation(line: 28, column: 10, scope: !161)
!167 = !DILocation(line: 1833, column: 33, scope: !168, inlinedAt: !170)
!168 = distinct !DISubprogram(name: "__set_short_size", scope: !169, file: !169, line: 1830, type: !9, scopeLine: 1830, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!169 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/string", directory: "")
!170 = distinct !DILocation(line: 2257, column: 5, scope: !171, inlinedAt: !172)
!171 = distinct !DISubprogram(name: "__init", scope: !169, file: !169, line: 2249, type: !9, scopeLine: 2249, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!172 = distinct !DILocation(line: 983, column: 5, scope: !173, inlinedAt: !174)
!173 = distinct !DISubprogram(name: "basic_string", scope: !169, file: !169, line: 981, type: !9, scopeLine: 982, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!174 = distinct !DILocation(line: 838, column: 45, scope: !175, inlinedAt: !176)
!175 = distinct !DISubprogram(name: "to_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >", scope: !14, file: !14, line: 837, type: !9, scopeLine: 837, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!176 = distinct !DILocation(line: 863, column: 10, scope: !177, inlinedAt: !178)
!177 = distinct !DISubprogram(name: "to_string", scope: !14, file: !14, line: 862, type: !9, scopeLine: 862, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!178 = distinct !DILocation(line: 28, column: 29, scope: !161)
!179 = !{!180, !182}
!180 = distinct !{!180, !181, !"_ZNKSt3__16bitsetILm16EE9to_stringB8ne180100IcNS_11char_traitsIcEENS_9allocatorIcEEEENS_12basic_stringIT_T0_T1_EES8_S8_: argument 0"}
!181 = distinct !{!181, !"_ZNKSt3__16bitsetILm16EE9to_stringB8ne180100IcNS_11char_traitsIcEENS_9allocatorIcEEEENS_12basic_stringIT_T0_T1_EES8_S8_"}
!182 = distinct !{!182, !183, !"_ZNKSt3__16bitsetILm16EE9to_stringB8ne180100Ecc: argument 0"}
!183 = distinct !{!183, !"_ZNKSt3__16bitsetILm16EE9to_stringB8ne180100Ecc"}
!184 = !DILocation(line: 1874, column: 65, scope: !185, inlinedAt: !186)
!185 = distinct !DISubprogram(name: "__get_short_pointer", scope: !169, file: !169, line: 1873, type: !9, scopeLine: 1873, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!186 = distinct !DILocation(line: 2258, column: 11, scope: !171, inlinedAt: !172)
!187 = !DILocation(line: 28, column: 14, scope: !188, inlinedAt: !190)
!188 = distinct !DISubprogram(name: "__fill_n<char *, unsigned long, char>", scope: !189, file: !189, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!189 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/fill_n.h", directory: "")
!190 = distinct !DILocation(line: 35, column: 10, scope: !191, inlinedAt: !192)
!191 = distinct !DISubprogram(name: "fill_n<char *, unsigned long, char>", scope: !189, file: !189, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!192 = distinct !DILocation(line: 252, column: 5, scope: !193, inlinedAt: !195)
!193 = distinct !DISubprogram(name: "assign", scope: !194, file: !194, line: 251, type: !9, scopeLine: 251, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!194 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/char_traits.h", directory: "")
!195 = distinct !DILocation(line: 2267, column: 3, scope: !171, inlinedAt: !172)
!196 = !{!37, !37, i64 0}
!197 = !DILocation(line: 2268, column: 23, scope: !171, inlinedAt: !172)
!198 = !DILocation(line: 190, column: 10, scope: !199, inlinedAt: !200)
!199 = distinct !DISubprogram(name: "assign", scope: !194, file: !194, line: 189, type: !9, scopeLine: 189, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!200 = distinct !DILocation(line: 2268, column: 3, scope: !171, inlinedAt: !172)
!201 = !DILocation(line: 158, column: 38, scope: !202, inlinedAt: !203)
!202 = distinct !DISubprogram(name: "operator bool", scope: !33, file: !33, line: 157, type: !9, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!203 = distinct !DILocation(line: 840, column: 9, scope: !175, inlinedAt: !176)
!204 = !DILocation(line: 158, column: 30, scope: !202, inlinedAt: !203)
!205 = !DILocation(line: 840, column: 9, scope: !175, inlinedAt: !176)
!206 = !DILocation(line: 0, scope: !207, inlinedAt: !208)
!207 = distinct !DISubprogram(name: "operator[]", scope: !169, file: !169, line: 1228, type: !9, scopeLine: 1228, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!208 = distinct !DILocation(line: 841, column: 7, scope: !175, inlinedAt: !176)
!209 = !DILocation(line: 841, column: 28, scope: !175, inlinedAt: !176)
!210 = !{!182}
!211 = !DILocation(line: 841, column: 7, scope: !175, inlinedAt: !176)
!212 = !DILocation(line: 28, column: 3, scope: !161)
!213 = distinct !DISubprogram(name: "bitset_from_string", scope: !1, file: !1, line: 31, type: !9, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!214 = !DILocation(line: 32, column: 3, scope: !213)
!215 = !DILocation(line: 32, column: 19, scope: !213)
!216 = !DILocation(line: 535, column: 10, scope: !217, inlinedAt: !218)
!217 = distinct !DISubprogram(name: "any", scope: !14, file: !14, line: 533, type: !9, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!218 = distinct !DILocation(line: 901, column: 16, scope: !219, inlinedAt: !220)
!219 = distinct !DISubprogram(name: "any", scope: !14, file: !14, line: 900, type: !9, scopeLine: 900, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!220 = distinct !DILocation(line: 33, column: 12, scope: !213)
!221 = !{!222, !36, i64 0}
!222 = !{!"_ZTSNSt3__18__bitsetILm1ELm16EEE", !36, i64 0}
!223 = !DILocation(line: 535, column: 19, scope: !217, inlinedAt: !218)
!224 = !DILocation(line: 33, column: 18, scope: !213)
!225 = !DILocation(line: 34, column: 1, scope: !213)
!226 = !DILocation(line: 33, column: 3, scope: !213)
!227 = distinct !DISubprogram(name: "bitset<char, std::__1::char_traits<char>, std::__1::allocator<char> >", scope: !14, file: !14, line: 651, type: !9, scopeLine: 657, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!228 = !DILocation(line: 484, column: 69, scope: !229, inlinedAt: !230)
!229 = distinct !DISubprogram(name: "__bitset", scope: !14, file: !14, line: 484, type: !9, scopeLine: 484, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!230 = distinct !DILocation(line: 651, column: 64, scope: !227)
!231 = !DILocation(line: 1773, column: 29, scope: !232, inlinedAt: !233)
!232 = distinct !DISubprogram(name: "__is_long", scope: !169, file: !169, line: 1769, type: !9, scopeLine: 1769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!233 = distinct !DILocation(line: 1177, column: 12, scope: !234, inlinedAt: !235)
!234 = distinct !DISubprogram(name: "size", scope: !169, file: !169, line: 1176, type: !9, scopeLine: 1176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!235 = distinct !DILocation(line: 658, column: 23, scope: !227)
!236 = !DILocation(line: 1773, column: 12, scope: !232, inlinedAt: !233)
!237 = !DILocation(line: 1177, column: 12, scope: !234, inlinedAt: !235)
!238 = !DILocation(line: 658, column: 15, scope: !227)
!239 = !DILocation(line: 658, column: 9, scope: !227)
!240 = !DILocation(line: 659, column: 7, scope: !227)
!241 = !DILocation(line: 661, column: 48, scope: !227)
!242 = !DILocation(line: 661, column: 21, scope: !227)
!243 = !DILocation(line: 1883, column: 12, scope: !244, inlinedAt: !245)
!244 = distinct !DISubprogram(name: "__get_pointer", scope: !169, file: !169, line: 1882, type: !9, scopeLine: 1882, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!245 = distinct !DILocation(line: 1597, column: 30, scope: !246, inlinedAt: !247)
!246 = distinct !DISubprogram(name: "data", scope: !169, file: !169, line: 1596, type: !9, scopeLine: 1596, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!247 = distinct !DILocation(line: 662, column: 70, scope: !227)
!248 = !DILocation(line: 662, column: 77, scope: !227)
!249 = !DILocation(line: 716, column: 30, scope: !250, inlinedAt: !251)
!250 = distinct !DISubprogram(name: "__init_from_string_view<char, std::__1::char_traits<char> >", scope: !14, file: !14, line: 715, type: !9, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!251 = distinct !DILocation(line: 662, column: 5, scope: !227)
!252 = !DILocation(line: 716, column: 5, scope: !250, inlinedAt: !251)
!253 = !DILocation(line: 716, column: 46, scope: !250, inlinedAt: !251)
!254 = distinct !{!254, !252, !255, !43}
!255 = !DILocation(line: 718, column: 80, scope: !250, inlinedAt: !251)
!256 = !DILocation(line: 720, column: 19, scope: !250, inlinedAt: !251)
!257 = !DILocation(line: 722, column: 5, scope: !250, inlinedAt: !251)
!258 = !DILocation(line: 399, column: 102, scope: !259, inlinedAt: !261)
!259 = distinct !DISubprogram(name: "operator[]", scope: !260, file: !260, line: 398, type: !9, scopeLine: 398, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!260 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/string_view", directory: "")
!261 = distinct !DILocation(line: 717, column: 24, scope: !250, inlinedAt: !251)
!262 = !DILocation(line: 717, column: 24, scope: !250, inlinedAt: !251)
!263 = !DILocation(line: 195, column: 17, scope: !264, inlinedAt: !265)
!264 = distinct !DISubprogram(name: "eq", scope: !194, file: !194, line: 194, type: !9, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!265 = distinct !DILocation(line: 717, column: 12, scope: !250, inlinedAt: !251)
!266 = !DILocation(line: 717, column: 44, scope: !250, inlinedAt: !251)
!267 = !DILocation(line: 718, column: 9, scope: !250, inlinedAt: !251)
!268 = !DILocation(line: 723, column: 37, scope: !250, inlinedAt: !251)
!269 = !DILocation(line: 399, column: 102, scope: !259, inlinedAt: !270)
!270 = distinct !DILocation(line: 723, column: 22, scope: !250, inlinedAt: !251)
!271 = !DILocation(line: 723, column: 22, scope: !250, inlinedAt: !251)
!272 = !DILocation(line: 195, column: 17, scope: !264, inlinedAt: !273)
!273 = distinct !DILocation(line: 724, column: 22, scope: !250, inlinedAt: !251)
!274 = !DILocation(line: 456, column: 51, scope: !275, inlinedAt: !276)
!275 = distinct !DISubprogram(name: "__make_ref", scope: !14, file: !14, line: 455, type: !9, scopeLine: 455, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!276 = distinct !DILocation(line: 685, column: 103, scope: !277, inlinedAt: !278)
!277 = distinct !DISubprogram(name: "operator[]", scope: !14, file: !14, line: 685, type: !9, scopeLine: 685, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!278 = distinct !DILocation(line: 724, column: 7, scope: !250, inlinedAt: !251)
!279 = !DILocation(line: 71, column: 9, scope: !280, inlinedAt: !281)
!280 = distinct !DISubprogram(name: "operator=", scope: !33, file: !33, line: 70, type: !9, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!281 = distinct !DILocation(line: 724, column: 20, scope: !250, inlinedAt: !251)
!282 = !DILocation(line: 0, scope: !280, inlinedAt: !281)
!283 = !DILocation(line: 722, column: 24, scope: !250, inlinedAt: !251)
!284 = distinct !{!284, !257, !285, !43}
!285 = !DILocation(line: 725, column: 5, scope: !250, inlinedAt: !251)
!286 = distinct !{!286, !287}
!287 = !{!"llvm.loop.unroll.disable"}
!288 = !DILocation(line: 213, column: 11, scope: !289, inlinedAt: !290)
!289 = distinct !DISubprogram(name: "fill_n<std::__1::__bitset<1UL, 16UL> >", scope: !33, file: !33, line: 212, type: !9, scopeLine: 212, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!290 = distinct !DILocation(line: 226, column: 3, scope: !291, inlinedAt: !292)
!291 = distinct !DISubprogram(name: "fill<std::__1::__bitset<1UL, 16UL> >", scope: !33, file: !33, line: 225, type: !9, scopeLine: 225, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!292 = distinct !DILocation(line: 726, column: 5, scope: !250, inlinedAt: !251)
!293 = !DILocation(line: 213, column: 7, scope: !289, inlinedAt: !290)
!294 = !DILocation(line: 960, column: 69, scope: !295, inlinedAt: !296)
!295 = distinct !DISubprogram(name: "operator-", scope: !33, file: !33, line: 959, type: !9, scopeLine: 959, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!296 = distinct !DILocation(line: 226, column: 68, scope: !291, inlinedAt: !292)
!297 = !DILocation(line: 185, column: 74, scope: !298, inlinedAt: !299)
!298 = distinct !DISubprogram(name: "__fill_n<false, std::__1::__bitset<1UL, 16UL> >", scope: !33, file: !33, line: 178, type: !9, scopeLine: 178, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!299 = distinct !DILocation(line: 217, column: 7, scope: !289, inlinedAt: !290)
!300 = !DILocation(line: 186, column: 30, scope: !298, inlinedAt: !299)
!301 = !DILocation(line: 187, column: 50, scope: !298, inlinedAt: !299)
!302 = !DILocation(line: 187, column: 103, scope: !298, inlinedAt: !299)
!303 = !DILocation(line: 187, column: 91, scope: !298, inlinedAt: !299)
!304 = !DILocation(line: 187, column: 69, scope: !298, inlinedAt: !299)
!305 = !DILocation(line: 191, column: 26, scope: !298, inlinedAt: !299)
!306 = !DILocation(line: 191, column: 23, scope: !298, inlinedAt: !299)
!307 = !DILocation(line: 192, column: 9, scope: !298, inlinedAt: !299)
!308 = !DILocation(line: 193, column: 5, scope: !298, inlinedAt: !299)
!309 = !DILocation(line: 196, column: 29, scope: !298, inlinedAt: !299)
!310 = !DILocation(line: 27, column: 14, scope: !311, inlinedAt: !312)
!311 = distinct !DISubprogram(name: "__fill_n<unsigned long *, unsigned long, unsigned long>", scope: !189, file: !189, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!312 = distinct !DILocation(line: 35, column: 10, scope: !313, inlinedAt: !314)
!313 = distinct !DISubprogram(name: "fill_n<unsigned long *, unsigned long, unsigned long>", scope: !189, file: !189, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!314 = distinct !DILocation(line: 197, column: 3, scope: !298, inlinedAt: !299)
!315 = !DILocation(line: 27, column: 3, scope: !311, inlinedAt: !312)
!316 = !DILocation(line: 28, column: 14, scope: !311, inlinedAt: !312)
!317 = !DILocation(line: 200, column: 11, scope: !298, inlinedAt: !299)
!318 = !DILocation(line: 200, column: 7, scope: !298, inlinedAt: !299)
!319 = !DILocation(line: 206, column: 23, scope: !298, inlinedAt: !299)
!320 = !DILocation(line: 202, column: 65, scope: !298, inlinedAt: !299)
!321 = !DILocation(line: 201, column: 20, scope: !298, inlinedAt: !299)
!322 = !DILocation(line: 202, column: 45, scope: !298, inlinedAt: !299)
!323 = !DILocation(line: 206, column: 26, scope: !298, inlinedAt: !299)
!324 = !DILocation(line: 207, column: 3, scope: !298, inlinedAt: !299)
!325 = !DILocation(line: 663, column: 3, scope: !227)
!326 = distinct !DISubprogram(name: "bitset_shift_count", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!327 = !DILocation(line: 37, column: 3, scope: !326)
!328 = !DILocation(line: 37, column: 22, scope: !326)
!329 = !DILocation(line: 281, column: 15, scope: !330, inlinedAt: !331)
!330 = distinct !DISubprogram(name: "__bitset", scope: !14, file: !14, line: 278, type: !9, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!331 = distinct !DILocation(line: 620, column: 86, scope: !332, inlinedAt: !333)
!332 = distinct !DISubprogram(name: "bitset", scope: !14, file: !14, line: 620, type: !9, scopeLine: 620, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!333 = distinct !DILocation(line: 37, column: 20, scope: !326)
!334 = !DILocation(line: 38, column: 34, scope: !326)
!335 = !DILocation(line: 38, column: 5, scope: !326)
!336 = !DILocation(line: 64, column: 63, scope: !337, inlinedAt: !338)
!337 = distinct !DISubprogram(name: "__count_bool<true, std::__1::__bitset<2UL, 128UL>, true>", scope: !91, file: !91, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!338 = distinct !DILocation(line: 77, column: 12, scope: !339, inlinedAt: !340)
!339 = distinct !DISubprogram(name: "__count<std::__1::_ClassicAlgPolicy, std::__1::__bitset<2UL, 128UL>, true, bool, std::__1::__identity, 0>", scope: !91, file: !91, line: 75, type: !9, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!340 = distinct !DILocation(line: 85, column: 10, scope: !341, inlinedAt: !342)
!341 = distinct !DISubprogram(name: "count<std::__1::__bit_iterator<std::__1::__bitset<2UL, 128UL>, true, 0UL>, bool>", scope: !91, file: !91, line: 83, type: !9, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!342 = distinct !DILocation(line: 868, column: 30, scope: !343, inlinedAt: !344)
!343 = distinct !DISubprogram(name: "count", scope: !14, file: !14, line: 867, type: !9, scopeLine: 867, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!344 = distinct !DILocation(line: 39, column: 12, scope: !326)
!345 = !DILocation(line: 31, column: 10, scope: !87, inlinedAt: !346)
!346 = distinct !DILocation(line: 64, column: 12, scope: !337, inlinedAt: !338)
!347 = !DILocation(line: 64, column: 9, scope: !337, inlinedAt: !338)
!348 = !DILocation(line: 708, column: 92, scope: !349, inlinedAt: !350)
!349 = distinct !DISubprogram(name: "none", scope: !14, file: !14, line: 708, type: !9, scopeLine: 708, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!350 = distinct !DILocation(line: 39, column: 25, scope: !326)
!351 = !DILocation(line: 39, column: 20, scope: !326)
!352 = !DILocation(line: 40, column: 1, scope: !326)
!353 = !DILocation(line: 39, column: 3, scope: !326)
!354 = distinct !DISubprogram(name: "operator<<=", scope: !14, file: !14, line: 756, type: !9, scopeLine: 756, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!355 = !DILocation(line: 757, column: 11, scope: !354)
!356 = !DILocation(line: 758, column: 68, scope: !354)
!357 = !DILocation(line: 203, column: 38, scope: !358, inlinedAt: !359)
!358 = distinct !DISubprogram(name: "__make_iter", scope: !14, file: !14, line: 202, type: !9, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!359 = distinct !DILocation(line: 758, column: 50, scope: !354)
!360 = !DILocation(line: 203, column: 57, scope: !358, inlinedAt: !359)
!361 = !DILocation(line: 203, column: 30, scope: !358, inlinedAt: !362)
!362 = distinct !DILocation(line: 758, column: 84, scope: !354)
!363 = !DILocation(line: 758, column: 3, scope: !354)
!364 = !DILocation(line: 476, column: 14, scope: !365, inlinedAt: !366)
!365 = distinct !DISubprogram(name: "copy_backward<std::__1::__bitset<2UL, 128UL>, false>", scope: !33, file: !33, line: 474, type: !9, scopeLine: 475, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!366 = distinct !DILocation(line: 758, column: 3, scope: !354)
!367 = !DILocation(line: 476, column: 21, scope: !365, inlinedAt: !366)
!368 = !DILocation(line: 476, column: 7, scope: !365, inlinedAt: !366)
!369 = !DILocation(line: 364, column: 11, scope: !370, inlinedAt: !371)
!370 = distinct !DISubprogram(name: "__copy_backward_aligned<std::__1::__bitset<2UL, 128UL>, false>", scope: !33, file: !33, line: 356, type: !9, scopeLine: 357, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!371 = distinct !DILocation(line: 477, column: 12, scope: !365, inlinedAt: !366)
!372 = !DILocation(line: 364, column: 7, scope: !370, inlinedAt: !371)
!373 = !DILocation(line: 381, column: 21, scope: !370, inlinedAt: !371)
!374 = !DILocation(line: 211, column: 22, scope: !375, inlinedAt: !377)
!375 = distinct !DISubprogram(name: "__constexpr_memmove<unsigned long, unsigned long, 0>", scope: !376, file: !376, line: 195, type: !9, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!376 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/constexpr_c_functions.h", directory: "")
!377 = distinct !DILocation(line: 66, column: 3, scope: !378, inlinedAt: !380)
!378 = distinct !DISubprogram(name: "__copy_trivial_impl<unsigned long, unsigned long>", scope: !379, file: !379, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!379 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!380 = distinct !DILocation(line: 104, column: 12, scope: !381, inlinedAt: !383)
!381 = distinct !DISubprogram(name: "operator()<unsigned long, unsigned long, 0>", scope: !382, file: !382, line: 103, type: !9, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!382 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy.h", directory: "")
!383 = distinct !DILocation(line: 109, column: 19, scope: !384, inlinedAt: !385)
!384 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial>, unsigned long *, unsigned long *, unsigned long *, 0>", scope: !379, file: !379, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!385 = distinct !DILocation(line: 133, column: 10, scope: !386, inlinedAt: !387)
!386 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial, unsigned long *, unsigned long *, unsigned long *>", scope: !379, file: !379, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!387 = distinct !DILocation(line: 111, column: 10, scope: !388, inlinedAt: !389)
!388 = distinct !DISubprogram(name: "__copy<std::__1::_ClassicAlgPolicy, unsigned long *, unsigned long *, unsigned long *>", scope: !382, file: !382, line: 110, type: !9, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!389 = distinct !DILocation(line: 118, column: 10, scope: !390, inlinedAt: !391)
!390 = distinct !DISubprogram(name: "copy<unsigned long *, unsigned long *>", scope: !382, file: !382, line: 117, type: !9, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!391 = distinct !DILocation(line: 55, column: 10, scope: !392, inlinedAt: !394)
!392 = distinct !DISubprogram(name: "copy_n<unsigned long *, unsigned long, unsigned long *, 0>", scope: !393, file: !393, line: 51, type: !9, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!393 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_n.h", directory: "")
!394 = distinct !DILocation(line: 383, column: 5, scope: !370, inlinedAt: !371)
!395 = !DILocation(line: 211, column: 14, scope: !375, inlinedAt: !377)
!396 = !DILocation(line: 64, column: 49, scope: !378, inlinedAt: !380)
!397 = !DILocation(line: 212, column: 5, scope: !375, inlinedAt: !377)
!398 = !{!399, !401}
!399 = distinct !{!399, !400, !"_ZNSt3__123__copy_backward_alignedB8ne180100INS_8__bitsetILm2ELm128EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_: argument 0"}
!400 = distinct !{!400, !"_ZNSt3__123__copy_backward_alignedB8ne180100INS_8__bitsetILm2ELm128EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_"}
!401 = distinct !{!401, !402, !"_ZNSt3__113copy_backwardB8ne180100INS_8__bitsetILm2ELm128EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_: argument 0"}
!402 = distinct !{!402, !"_ZNSt3__113copy_backwardB8ne180100INS_8__bitsetILm2ELm128EEELb0EEENS_14__bit_iteratorIT_Lb0ELi0EEENS3_IS4_XT0_ELi0EEES6_S5_"}
!403 = !DILocation(line: 213, column: 3, scope: !375, inlinedAt: !377)
!404 = !DILocation(line: 384, column: 9, scope: !370, inlinedAt: !371)
!405 = !DILocation(line: 386, column: 13, scope: !370, inlinedAt: !371)
!406 = !DILocation(line: 386, column: 9, scope: !370, inlinedAt: !371)
!407 = !DILocation(line: 387, column: 67, scope: !370, inlinedAt: !371)
!408 = !DILocation(line: 387, column: 47, scope: !370, inlinedAt: !371)
!409 = !DILocation(line: 388, column: 29, scope: !370, inlinedAt: !371)
!410 = !DILocation(line: 388, column: 28, scope: !370, inlinedAt: !371)
!411 = !DILocation(line: 388, column: 45, scope: !370, inlinedAt: !371)
!412 = !DILocation(line: 389, column: 29, scope: !370, inlinedAt: !371)
!413 = !DILocation(line: 389, column: 8, scope: !370, inlinedAt: !371)
!414 = !DILocation(line: 389, column: 26, scope: !370, inlinedAt: !371)
!415 = !DILocation(line: 390, column: 24, scope: !370, inlinedAt: !371)
!416 = !DILocation(line: 392, column: 5, scope: !370, inlinedAt: !371)
!417 = !DILocation(line: 203, column: 30, scope: !358, inlinedAt: !359)
!418 = !DILocation(line: 874, column: 9, scope: !419, inlinedAt: !420)
!419 = distinct !DISubprogram(name: "__bit_iterator", scope: !33, file: !33, line: 873, type: !9, scopeLine: 875, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!420 = distinct !DILocation(line: 478, column: 41, scope: !365, inlinedAt: !366)
!421 = !{!422, !123, i64 0}
!422 = !{!"_ZTSNSt3__114__bit_iteratorINS_8__bitsetILm2ELm128EEELb0ELm0EEE", !123, i64 0, !124, i64 8}
!423 = !{!401}
!424 = !DILocation(line: 875, column: 9, scope: !419, inlinedAt: !420)
!425 = !{!422, !124, i64 8}
!426 = !DILocation(line: 874, column: 9, scope: !419, inlinedAt: !427)
!427 = distinct !DILocation(line: 478, column: 50, scope: !365, inlinedAt: !366)
!428 = !DILocation(line: 875, column: 9, scope: !419, inlinedAt: !427)
!429 = !DILocation(line: 874, column: 9, scope: !419, inlinedAt: !430)
!430 = distinct !DILocation(line: 478, column: 58, scope: !365, inlinedAt: !366)
!431 = !DILocation(line: 875, column: 9, scope: !419, inlinedAt: !430)
!432 = !DILocation(line: 478, column: 10, scope: !365, inlinedAt: !366)
!433 = !DILocation(line: 479, column: 1, scope: !365, inlinedAt: !366)
!434 = !DILocation(line: 213, column: 11, scope: !435, inlinedAt: !436)
!435 = distinct !DISubprogram(name: "fill_n<std::__1::__bitset<2UL, 128UL> >", scope: !33, file: !33, line: 212, type: !9, scopeLine: 212, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!436 = distinct !DILocation(line: 759, column: 3, scope: !354)
!437 = !DILocation(line: 213, column: 7, scope: !435, inlinedAt: !436)
!438 = !DILocation(line: 196, column: 29, scope: !439, inlinedAt: !440)
!439 = distinct !DISubprogram(name: "__fill_n<false, std::__1::__bitset<2UL, 128UL> >", scope: !33, file: !33, line: 178, type: !9, scopeLine: 178, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!440 = distinct !DILocation(line: 217, column: 7, scope: !435, inlinedAt: !436)
!441 = !DILocation(line: 27, column: 14, scope: !311, inlinedAt: !442)
!442 = distinct !DILocation(line: 35, column: 10, scope: !313, inlinedAt: !443)
!443 = distinct !DILocation(line: 197, column: 3, scope: !439, inlinedAt: !440)
!444 = !DILocation(line: 27, column: 3, scope: !311, inlinedAt: !442)
!445 = !DILocation(line: 28, column: 14, scope: !311, inlinedAt: !442)
!446 = !DILocation(line: 200, column: 11, scope: !439, inlinedAt: !440)
!447 = !DILocation(line: 200, column: 7, scope: !439, inlinedAt: !440)
!448 = !DILocation(line: 201, column: 20, scope: !439, inlinedAt: !440)
!449 = !DILocation(line: 202, column: 65, scope: !439, inlinedAt: !440)
!450 = !DILocation(line: 202, column: 45, scope: !439, inlinedAt: !440)
!451 = !DILocation(line: 206, column: 26, scope: !439, inlinedAt: !440)
!452 = !DILocation(line: 206, column: 23, scope: !439, inlinedAt: !440)
!453 = !DILocation(line: 207, column: 3, scope: !439, inlinedAt: !440)
!454 = !DILocation(line: 760, column: 3, scope: !354)
!455 = distinct !DISubprogram(name: "__throw_out_of_range", scope: !456, file: !456, line: 247, type: !9, scopeLine: 247, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!456 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!457 = !DILocation(line: 249, column: 3, scope: !455)
!458 = !DILocation(line: 249, column: 9, scope: !455)
!459 = !DILocation(line: 253, column: 1, scope: !455)
!460 = distinct !DISubprogram(name: "out_of_range", scope: !456, file: !456, line: 163, type: !9, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!461 = !DILocation(line: 163, column: 66, scope: !460)
!462 = !DILocation(line: 163, column: 83, scope: !460)
!463 = !{!464, !464, i64 0}
!464 = !{!"vtable pointer", !38, i64 0}
!465 = !DILocation(line: 163, column: 84, scope: !460)
!466 = distinct !DISubprogram(name: "__copy_backward_unaligned<std::__1::__bitset<1UL, 32UL>, false>", scope: !33, file: !33, line: 398, type: !9, scopeLine: 399, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!467 = !DILocation(line: 960, column: 17, scope: !468, inlinedAt: !469)
!468 = distinct !DISubprogram(name: "operator-", scope: !33, file: !33, line: 959, type: !9, scopeLine: 959, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!469 = distinct !DILocation(line: 405, column: 38, scope: !466)
!470 = !DILocation(line: 960, column: 30, scope: !468, inlinedAt: !469)
!471 = !DILocation(line: 960, column: 24, scope: !468, inlinedAt: !469)
!472 = !DILocation(line: 960, column: 38, scope: !468, inlinedAt: !469)
!473 = !DILocation(line: 960, column: 62, scope: !468, inlinedAt: !469)
!474 = !DILocation(line: 960, column: 58, scope: !468, inlinedAt: !469)
!475 = !DILocation(line: 960, column: 56, scope: !468, inlinedAt: !469)
!476 = !DILocation(line: 960, column: 75, scope: !468, inlinedAt: !469)
!477 = !DILocation(line: 960, column: 71, scope: !468, inlinedAt: !469)
!478 = !DILocation(line: 960, column: 69, scope: !468, inlinedAt: !469)
!479 = !DILocation(line: 406, column: 11, scope: !466)
!480 = !DILocation(line: 406, column: 7, scope: !466)
!481 = !DILocation(line: 875, column: 21, scope: !119, inlinedAt: !482)
!482 = distinct !DILocation(line: 470, column: 10, scope: !466)
!483 = !DILocation(line: 408, column: 23, scope: !466)
!484 = !DILocation(line: 408, column: 9, scope: !466)
!485 = !DILocation(line: 440, column: 53, scope: !466)
!486 = !DILocation(line: 409, column: 30, scope: !466)
!487 = !DILocation(line: 410, column: 11, scope: !466)
!488 = !DILocation(line: 411, column: 46, scope: !466)
!489 = !DILocation(line: 412, column: 68, scope: !466)
!490 = !DILocation(line: 412, column: 50, scope: !466)
!491 = !DILocation(line: 412, column: 99, scope: !466)
!492 = !DILocation(line: 412, column: 77, scope: !466)
!493 = !DILocation(line: 413, column: 30, scope: !466)
!494 = !DILocation(line: 413, column: 45, scope: !466)
!495 = !DILocation(line: 414, column: 57, scope: !466)
!496 = !DILocation(line: 415, column: 74, scope: !466)
!497 = !DILocation(line: 415, column: 30, scope: !466)
!498 = !DILocation(line: 416, column: 17, scope: !466)
!499 = !DILocation(line: 416, column: 11, scope: !466)
!500 = !DILocation(line: 414, column: 46, scope: !466)
!501 = !DILocation(line: 417, column: 55, scope: !466)
!502 = !DILocation(line: 417, column: 35, scope: !466)
!503 = !DILocation(line: 417, column: 87, scope: !466)
!504 = !DILocation(line: 417, column: 65, scope: !466)
!505 = !DILocation(line: 418, column: 29, scope: !466)
!506 = !DILocation(line: 418, column: 19, scope: !466)
!507 = !DILocation(line: 418, column: 26, scope: !466)
!508 = !DILocation(line: 419, column: 29, scope: !466)
!509 = !DILocation(line: 419, column: 13, scope: !466)
!510 = !DILocation(line: 0, scope: !466)
!511 = !DILocation(line: 423, column: 49, scope: !466)
!512 = !DILocation(line: 423, column: 25, scope: !466)
!513 = !DILocation(line: 424, column: 14, scope: !466)
!514 = !DILocation(line: 425, column: 7, scope: !466)
!515 = !DILocation(line: 426, column: 16, scope: !466)
!516 = !DILocation(line: 426, column: 11, scope: !466)
!517 = !DILocation(line: 428, column: 9, scope: !466)
!518 = !DILocation(line: 429, column: 49, scope: !466)
!519 = !DILocation(line: 429, column: 25, scope: !466)
!520 = !DILocation(line: 430, column: 46, scope: !466)
!521 = !DILocation(line: 431, column: 29, scope: !466)
!522 = !DILocation(line: 431, column: 26, scope: !466)
!523 = !DILocation(line: 432, column: 31, scope: !466)
!524 = !DILocation(line: 432, column: 23, scope: !466)
!525 = !DILocation(line: 433, column: 46, scope: !466)
!526 = !DILocation(line: 433, column: 53, scope: !466)
!527 = !DILocation(line: 433, column: 33, scope: !466)
!528 = !DILocation(line: 433, column: 26, scope: !466)
!529 = !DILocation(line: 434, column: 7, scope: !466)
!530 = !DILocation(line: 440, column: 42, scope: !466)
!531 = !DILocation(line: 441, column: 45, scope: !466)
!532 = !DILocation(line: 442, column: 16, scope: !466)
!533 = !DILocation(line: 442, column: 5, scope: !466)
!534 = !DILocation(line: 443, column: 29, scope: !466)
!535 = !DILocation(line: 443, column: 28, scope: !466)
!536 = !DILocation(line: 444, column: 17, scope: !466)
!537 = !DILocation(line: 444, column: 24, scope: !466)
!538 = !DILocation(line: 445, column: 31, scope: !466)
!539 = !DILocation(line: 445, column: 24, scope: !466)
!540 = !DILocation(line: 446, column: 8, scope: !466)
!541 = !DILocation(line: 446, column: 26, scope: !466)
!542 = !DILocation(line: 447, column: 31, scope: !466)
!543 = !DILocation(line: 447, column: 24, scope: !466)
!544 = !DILocation(line: 442, column: 40, scope: !466)
!545 = distinct !{!545, !533, !546, !43}
!546 = !DILocation(line: 448, column: 5, scope: !466)
!547 = !DILocation(line: 450, column: 13, scope: !466)
!548 = !DILocation(line: 450, column: 9, scope: !466)
!549 = !DILocation(line: 451, column: 68, scope: !466)
!550 = !DILocation(line: 451, column: 48, scope: !466)
!551 = !DILocation(line: 452, column: 30, scope: !466)
!552 = !DILocation(line: 452, column: 29, scope: !466)
!553 = !DILocation(line: 452, column: 46, scope: !466)
!554 = !DILocation(line: 454, column: 72, scope: !466)
!555 = !DILocation(line: 454, column: 29, scope: !466)
!556 = !DILocation(line: 455, column: 69, scope: !466)
!557 = !DILocation(line: 455, column: 49, scope: !466)
!558 = !DILocation(line: 455, column: 78, scope: !466)
!559 = !DILocation(line: 456, column: 27, scope: !466)
!560 = !DILocation(line: 456, column: 17, scope: !466)
!561 = !DILocation(line: 456, column: 24, scope: !466)
!562 = !DILocation(line: 457, column: 31, scope: !466)
!563 = !DILocation(line: 457, column: 24, scope: !466)
!564 = !DILocation(line: 458, column: 47, scope: !466)
!565 = !DILocation(line: 458, column: 23, scope: !466)
!566 = !DILocation(line: 459, column: 11, scope: !466)
!567 = !DILocation(line: 460, column: 15, scope: !466)
!568 = !DILocation(line: 460, column: 11, scope: !466)
!569 = !DILocation(line: 462, column: 9, scope: !466)
!570 = !DILocation(line: 463, column: 49, scope: !466)
!571 = !DILocation(line: 463, column: 25, scope: !466)
!572 = !DILocation(line: 464, column: 46, scope: !466)
!573 = !DILocation(line: 465, column: 29, scope: !466)
!574 = !DILocation(line: 465, column: 26, scope: !466)
!575 = !DILocation(line: 466, column: 78, scope: !466)
!576 = !DILocation(line: 466, column: 53, scope: !466)
!577 = !DILocation(line: 466, column: 33, scope: !466)
!578 = !DILocation(line: 466, column: 26, scope: !466)
!579 = !DILocation(line: 467, column: 7, scope: !466)
!580 = !DILocation(line: 874, column: 21, scope: !119, inlinedAt: !482)
!581 = !DILocation(line: 874, column: 9, scope: !119, inlinedAt: !482)
!582 = !DILocation(line: 875, column: 9, scope: !119, inlinedAt: !482)
!583 = !DILocation(line: 471, column: 1, scope: !466)
!584 = distinct !DISubprogram(name: "__throw_invalid_argument", scope: !456, file: !456, line: 231, type: !9, scopeLine: 231, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!585 = !DILocation(line: 233, column: 3, scope: !584)
!586 = !DILocation(line: 233, column: 9, scope: !584)
!587 = !DILocation(line: 237, column: 1, scope: !584)
!588 = distinct !DISubprogram(name: "invalid_argument", scope: !456, file: !456, line: 140, type: !9, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!589 = !DILocation(line: 140, column: 70, scope: !588)
!590 = !DILocation(line: 140, column: 87, scope: !588)
!591 = !DILocation(line: 140, column: 88, scope: !588)
!592 = distinct !DISubprogram(name: "__copy_backward_unaligned<std::__1::__bitset<2UL, 128UL>, false>", scope: !33, file: !33, line: 398, type: !9, scopeLine: 399, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!593 = !DILocation(line: 960, column: 17, scope: !594, inlinedAt: !595)
!594 = distinct !DISubprogram(name: "operator-", scope: !33, file: !33, line: 959, type: !9, scopeLine: 959, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!595 = distinct !DILocation(line: 405, column: 38, scope: !592)
!596 = !DILocation(line: 960, column: 30, scope: !594, inlinedAt: !595)
!597 = !DILocation(line: 960, column: 24, scope: !594, inlinedAt: !595)
!598 = !DILocation(line: 960, column: 38, scope: !594, inlinedAt: !595)
!599 = !DILocation(line: 960, column: 62, scope: !594, inlinedAt: !595)
!600 = !DILocation(line: 960, column: 58, scope: !594, inlinedAt: !595)
!601 = !DILocation(line: 960, column: 56, scope: !594, inlinedAt: !595)
!602 = !DILocation(line: 960, column: 75, scope: !594, inlinedAt: !595)
!603 = !DILocation(line: 960, column: 71, scope: !594, inlinedAt: !595)
!604 = !DILocation(line: 960, column: 69, scope: !594, inlinedAt: !595)
!605 = !DILocation(line: 406, column: 11, scope: !592)
!606 = !DILocation(line: 406, column: 7, scope: !592)
!607 = !DILocation(line: 875, column: 21, scope: !419, inlinedAt: !608)
!608 = distinct !DILocation(line: 470, column: 10, scope: !592)
!609 = !DILocation(line: 408, column: 23, scope: !592)
!610 = !DILocation(line: 408, column: 9, scope: !592)
!611 = !DILocation(line: 440, column: 53, scope: !592)
!612 = !DILocation(line: 409, column: 30, scope: !592)
!613 = !DILocation(line: 410, column: 11, scope: !592)
!614 = !DILocation(line: 411, column: 46, scope: !592)
!615 = !DILocation(line: 412, column: 68, scope: !592)
!616 = !DILocation(line: 412, column: 50, scope: !592)
!617 = !DILocation(line: 412, column: 99, scope: !592)
!618 = !DILocation(line: 412, column: 77, scope: !592)
!619 = !DILocation(line: 413, column: 30, scope: !592)
!620 = !DILocation(line: 413, column: 45, scope: !592)
!621 = !DILocation(line: 414, column: 57, scope: !592)
!622 = !DILocation(line: 415, column: 74, scope: !592)
!623 = !DILocation(line: 415, column: 30, scope: !592)
!624 = !DILocation(line: 416, column: 17, scope: !592)
!625 = !DILocation(line: 416, column: 11, scope: !592)
!626 = !DILocation(line: 414, column: 46, scope: !592)
!627 = !DILocation(line: 417, column: 55, scope: !592)
!628 = !DILocation(line: 417, column: 35, scope: !592)
!629 = !DILocation(line: 417, column: 87, scope: !592)
!630 = !DILocation(line: 417, column: 65, scope: !592)
!631 = !DILocation(line: 418, column: 29, scope: !592)
!632 = !DILocation(line: 418, column: 19, scope: !592)
!633 = !DILocation(line: 418, column: 26, scope: !592)
!634 = !DILocation(line: 419, column: 29, scope: !592)
!635 = !DILocation(line: 419, column: 13, scope: !592)
!636 = !DILocation(line: 0, scope: !592)
!637 = !DILocation(line: 423, column: 49, scope: !592)
!638 = !DILocation(line: 423, column: 25, scope: !592)
!639 = !DILocation(line: 424, column: 14, scope: !592)
!640 = !DILocation(line: 425, column: 7, scope: !592)
!641 = !DILocation(line: 426, column: 16, scope: !592)
!642 = !DILocation(line: 426, column: 11, scope: !592)
!643 = !DILocation(line: 428, column: 9, scope: !592)
!644 = !DILocation(line: 429, column: 49, scope: !592)
!645 = !DILocation(line: 429, column: 25, scope: !592)
!646 = !DILocation(line: 430, column: 46, scope: !592)
!647 = !DILocation(line: 431, column: 29, scope: !592)
!648 = !DILocation(line: 431, column: 26, scope: !592)
!649 = !DILocation(line: 432, column: 31, scope: !592)
!650 = !DILocation(line: 432, column: 23, scope: !592)
!651 = !DILocation(line: 433, column: 46, scope: !592)
!652 = !DILocation(line: 433, column: 53, scope: !592)
!653 = !DILocation(line: 433, column: 33, scope: !592)
!654 = !DILocation(line: 433, column: 26, scope: !592)
!655 = !DILocation(line: 434, column: 7, scope: !592)
!656 = !DILocation(line: 440, column: 42, scope: !592)
!657 = !DILocation(line: 441, column: 45, scope: !592)
!658 = !DILocation(line: 442, column: 16, scope: !592)
!659 = !DILocation(line: 442, column: 5, scope: !592)
!660 = !DILocation(line: 443, column: 29, scope: !592)
!661 = !DILocation(line: 443, column: 28, scope: !592)
!662 = !DILocation(line: 444, column: 17, scope: !592)
!663 = !DILocation(line: 444, column: 24, scope: !592)
!664 = !DILocation(line: 445, column: 31, scope: !592)
!665 = !DILocation(line: 445, column: 24, scope: !592)
!666 = !DILocation(line: 446, column: 8, scope: !592)
!667 = !DILocation(line: 446, column: 26, scope: !592)
!668 = !DILocation(line: 447, column: 31, scope: !592)
!669 = !DILocation(line: 447, column: 24, scope: !592)
!670 = !DILocation(line: 442, column: 40, scope: !592)
!671 = distinct !{!671, !659, !672, !43}
!672 = !DILocation(line: 448, column: 5, scope: !592)
!673 = !DILocation(line: 450, column: 13, scope: !592)
!674 = !DILocation(line: 450, column: 9, scope: !592)
!675 = !DILocation(line: 451, column: 68, scope: !592)
!676 = !DILocation(line: 451, column: 48, scope: !592)
!677 = !DILocation(line: 452, column: 30, scope: !592)
!678 = !DILocation(line: 452, column: 29, scope: !592)
!679 = !DILocation(line: 452, column: 46, scope: !592)
!680 = !DILocation(line: 454, column: 72, scope: !592)
!681 = !DILocation(line: 454, column: 29, scope: !592)
!682 = !DILocation(line: 455, column: 69, scope: !592)
!683 = !DILocation(line: 455, column: 49, scope: !592)
!684 = !DILocation(line: 455, column: 78, scope: !592)
!685 = !DILocation(line: 456, column: 27, scope: !592)
!686 = !DILocation(line: 456, column: 17, scope: !592)
!687 = !DILocation(line: 456, column: 24, scope: !592)
!688 = !DILocation(line: 457, column: 31, scope: !592)
!689 = !DILocation(line: 457, column: 24, scope: !592)
!690 = !DILocation(line: 458, column: 47, scope: !592)
!691 = !DILocation(line: 458, column: 23, scope: !592)
!692 = !DILocation(line: 459, column: 11, scope: !592)
!693 = !DILocation(line: 460, column: 15, scope: !592)
!694 = !DILocation(line: 460, column: 11, scope: !592)
!695 = !DILocation(line: 462, column: 9, scope: !592)
!696 = !DILocation(line: 463, column: 49, scope: !592)
!697 = !DILocation(line: 463, column: 25, scope: !592)
!698 = !DILocation(line: 464, column: 46, scope: !592)
!699 = !DILocation(line: 465, column: 29, scope: !592)
!700 = !DILocation(line: 465, column: 26, scope: !592)
!701 = !DILocation(line: 466, column: 78, scope: !592)
!702 = !DILocation(line: 466, column: 53, scope: !592)
!703 = !DILocation(line: 466, column: 33, scope: !592)
!704 = !DILocation(line: 466, column: 26, scope: !592)
!705 = !DILocation(line: 467, column: 7, scope: !592)
!706 = !DILocation(line: 874, column: 21, scope: !419, inlinedAt: !608)
!707 = !DILocation(line: 874, column: 9, scope: !419, inlinedAt: !608)
!708 = !DILocation(line: 875, column: 9, scope: !419, inlinedAt: !608)
!709 = !DILocation(line: 471, column: 1, scope: !592)
