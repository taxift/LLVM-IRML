; ModuleID = 's19_random_distributions.cpp'
source_filename = "s19_random_distributions.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%"class.std::__1::mersenne_twister_engine" = type { [624 x i64], i64 }
%"class.std::__1::linear_congruential_engine" = type { i64 }
%"class.std::__1::uniform_int_distribution" = type { %"class.std::__1::uniform_int_distribution<>::param_type" }
%"class.std::__1::uniform_int_distribution<>::param_type" = type { i32, i32 }
%"class.std::__1::mersenne_twister_engine.0" = type { [312 x i64], i64 }
%"class.std::__1::normal_distribution" = type <{ %"class.std::__1::normal_distribution<>::param_type", double, i8, [7 x i8] }>
%"class.std::__1::normal_distribution<>::param_type" = type { double, double }
%"class.std::__1::subtract_with_carry_engine" = type { [24 x i64], i64, i64 }
%"class.std::__1::uniform_int_distribution.12" = type { %"class.std::__1::uniform_int_distribution<long>::param_type" }
%"class.std::__1::uniform_int_distribution<long>::param_type" = type { i64, i64 }
%"class.std::__1::vector" = type { ptr, ptr, %"class.std::__1::__compressed_pair" }
%"class.std::__1::__compressed_pair" = type { %"struct.std::__1::__compressed_pair_elem" }
%"struct.std::__1::__compressed_pair_elem" = type { ptr }
%"class.std::__1::discrete_distribution" = type { %"class.std::__1::discrete_distribution<>::param_type" }
%"class.std::__1::discrete_distribution<>::param_type" = type { %"class.std::__1::vector.2" }
%"class.std::__1::vector.2" = type { ptr, ptr, %"class.std::__1::__compressed_pair.3" }
%"class.std::__1::__compressed_pair.3" = type { %"struct.std::__1::__compressed_pair_elem.4" }
%"struct.std::__1::__compressed_pair_elem.4" = type { ptr }
%"class.std::__1::__independent_bits_engine.13" = type { ptr, i64, i64, i64, i64, i64, i64, i64, i64 }

$__clang_call_terminate = comdat any

$_ZNSt3__124uniform_int_distributionIiEclINS_26linear_congruential_engineImLm48271ELm0ELm2147483647EEEEEiRT_RKNS1_10param_typeE = comdat any

$_ZNSt3__119normal_distributionIdEclINS_23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEEEdRT_RKNS1_10param_typeE = comdat any

$_ZNSt3__118generate_canonicalB8ne180100IdLm53ENS_26subtract_with_carry_engineImLm24ELm10ELm24EEEEET_RT1_ = comdat any

$_ZNSt3__124uniform_int_distributionIlEclINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEElRT_RKNS1_10param_typeE = comdat any

$_ZNSt3__125__independent_bits_engineINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEmE6__evalENS_17integral_constantIbLb1EEE = comdat any

$_ZNSt3__121discrete_distributionIiE10param_type6__initEv = comdat any

$_ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ne180100Ev = comdat any

$_ZNSt3__120__throw_length_errorB8ne180100EPKc = comdat any

$_ZNSt12length_errorC2B8ne180100EPKc = comdat any

$_ZSt28__throw_bad_array_new_lengthB8ne180100v = comdat any

$_ZNSt3__16vectorIdNS_9allocatorIdEEE13shrink_to_fitEv = comdat any

$_ZNSt3__121discrete_distributionIiEclINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEEiRT_RKNS1_10param_typeE = comdat any

@constinit = private unnamed_addr constant [4 x double] [double 1.000000e+00, double 2.000000e+00, double 3.000000e+00, double 4.000000e+00], align 8
@.str = private unnamed_addr constant [7 x i8] c"vector\00", align 1
@_ZTISt12length_error = external constant ptr
@_ZTVSt12length_error = external unnamed_addr constant { [5 x ptr] }, align 8
@_ZTISt20bad_array_new_length = external constant ptr

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef double @_Z16rnd_uniform_meanji(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !8 {
  %3 = alloca %"class.std::__1::mersenne_twister_engine", align 8
  call void @llvm.lifetime.start.p0(i64 5000, ptr nonnull %3) #15, !dbg !11
  %4 = zext i32 %0 to i64, !dbg !12
  store i64 %4, ptr %3, align 8, !dbg !13, !tbaa !19
  br label %5, !dbg !23

5:                                                ; preds = %30, %2
  %6 = phi i64 [ %4, %2 ], [ %35, %30 ], !dbg !24
  %7 = phi i64 [ 1, %2 ], [ %37, %30 ]
  %8 = lshr i64 %6, 30, !dbg !25
  %9 = xor i64 %8, %6, !dbg !28
  %10 = mul nuw nsw i64 %9, 1812433253, !dbg !29
  %11 = add nuw i64 %10, %7, !dbg !30
  %12 = and i64 %11, 4294967295, !dbg !31
  %13 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %7, !dbg !32
  store i64 %12, ptr %13, align 8, !dbg !33, !tbaa !19
  %14 = add nuw nsw i64 %7, 1, !dbg !34
  %15 = lshr i64 %12, 30, !dbg !25
  %16 = xor i64 %15, %11, !dbg !28
  %17 = mul i64 %16, 1812433253, !dbg !29
  %18 = add i64 %17, %14, !dbg !30
  %19 = and i64 %18, 4294967295, !dbg !31
  %20 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %14, !dbg !32
  store i64 %19, ptr %20, align 8, !dbg !33, !tbaa !19
  %21 = add nuw nsw i64 %7, 2, !dbg !34
  %22 = lshr i64 %19, 30, !dbg !25
  %23 = xor i64 %22, %18, !dbg !28
  %24 = mul i64 %23, 1812433253, !dbg !29
  %25 = add i64 %24, %21, !dbg !30
  %26 = and i64 %25, 4294967295, !dbg !31
  %27 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %21, !dbg !32
  store i64 %26, ptr %27, align 8, !dbg !33, !tbaa !19
  %28 = add nuw nsw i64 %7, 3, !dbg !34
  %29 = icmp eq i64 %28, 624, !dbg !35
  br i1 %29, label %38, label %30, !dbg !23, !llvm.loop !36

30:                                               ; preds = %5
  %31 = lshr i64 %26, 30, !dbg !25
  %32 = xor i64 %31, %25, !dbg !28
  %33 = mul i64 %32, 1812433253, !dbg !29
  %34 = add i64 %33, %28, !dbg !30
  %35 = and i64 %34, 4294967295, !dbg !31
  %36 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %28, !dbg !32
  store i64 %35, ptr %36, align 8, !dbg !33, !tbaa !19
  %37 = add nuw nsw i64 %7, 4, !dbg !34
  br label %5

38:                                               ; preds = %5
  %39 = getelementptr inbounds %"class.std::__1::mersenne_twister_engine", ptr %3, i64 0, i32 1, !dbg !39
  store i64 0, ptr %39, align 8, !dbg !40, !tbaa !41
  %40 = icmp sgt i32 %1, 0, !dbg !43
  br i1 %40, label %47, label %41, !dbg !44

41:                                               ; preds = %47, %38
  %42 = phi double [ 0.000000e+00, %38 ], [ %120, %47 ], !dbg !45
  %43 = icmp eq i32 %1, 0, !dbg !46
  %44 = sitofp i32 %1 to double, !dbg !46
  %45 = fdiv double %42, %44, !dbg !46
  %46 = select i1 %43, double 0.000000e+00, double %45, !dbg !46
  call void @llvm.lifetime.end.p0(i64 5000, ptr nonnull %3) #15, !dbg !47
  ret double %46, !dbg !48

47:                                               ; preds = %38, %47
  %48 = phi i64 [ %87, %47 ], [ 0, %38 ], !dbg !49
  %49 = phi i32 [ %121, %47 ], [ 0, %38 ]
  %50 = phi double [ %120, %47 ], [ 0.000000e+00, %38 ]
  %51 = add nsw i64 %48, 1, !dbg !60
  %52 = urem i64 %51, 624, !dbg !61
  %53 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %48, !dbg !62
  %54 = load i64, ptr %53, align 8, !dbg !62, !tbaa !19
  %55 = and i64 %54, -2147483648, !dbg !63
  %56 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %52, !dbg !64
  %57 = load i64, ptr %56, align 8, !dbg !64, !tbaa !19
  %58 = and i64 %57, 2147483646, !dbg !65
  %59 = or disjoint i64 %58, %55, !dbg !66
  %60 = add nsw i64 %48, 397, !dbg !67
  %61 = urem i64 %60, 624, !dbg !68
  %62 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %61, !dbg !69
  %63 = load i64, ptr %62, align 8, !dbg !69, !tbaa !19
  %64 = lshr exact i64 %59, 1, !dbg !70
  %65 = xor i64 %64, %63, !dbg !73
  %66 = and i64 %57, 1, !dbg !74
  %67 = icmp eq i64 %66, 0, !dbg !74
  %68 = select i1 %67, i64 0, i64 2567483615, !dbg !74
  %69 = xor i64 %65, %68, !dbg !75
  store i64 %69, ptr %53, align 8, !dbg !76, !tbaa !19
  %70 = load i64, ptr %39, align 8, !dbg !77, !tbaa !41
  %71 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %70, !dbg !78
  %72 = load i64, ptr %71, align 8, !dbg !78, !tbaa !19
  %73 = lshr i64 %72, 11, !dbg !79
  %74 = and i64 %73, 4294967295, !dbg !82
  %75 = xor i64 %74, %72, !dbg !83
  store i64 %52, ptr %39, align 8, !dbg !84, !tbaa !41
  %76 = shl i64 %75, 7, !dbg !85
  %77 = and i64 %76, 2636928640, !dbg !88
  %78 = xor i64 %77, %75, !dbg !89
  %79 = shl i64 %78, 15, !dbg !90
  %80 = and i64 %79, 4022730752, !dbg !93
  %81 = xor i64 %80, %78, !dbg !94
  %82 = lshr i64 %81, 18, !dbg !95
  %83 = xor i64 %82, %81, !dbg !98
  %84 = uitofp i64 %83 to double, !dbg !99
  %85 = add nuw nsw i64 %52, 1, !dbg !100
  %86 = icmp eq i64 %85, 624, !dbg !102
  %87 = select i1 %86, i64 0, i64 %85, !dbg !102
  %88 = load i64, ptr %56, align 8, !dbg !103, !tbaa !19
  %89 = and i64 %88, -2147483648, !dbg !104
  %90 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %87, !dbg !105
  %91 = load i64, ptr %90, align 8, !dbg !105, !tbaa !19
  %92 = and i64 %91, 2147483646, !dbg !106
  %93 = or disjoint i64 %92, %89, !dbg !107
  %94 = icmp ult i64 %52, 227, !dbg !108
  %95 = select i1 %94, i64 397, i64 -227, !dbg !108
  %96 = add nsw i64 %95, %52, !dbg !108
  %97 = getelementptr inbounds [624 x i64], ptr %3, i64 0, i64 %96, !dbg !109
  %98 = load i64, ptr %97, align 8, !dbg !109, !tbaa !19
  %99 = lshr exact i64 %93, 1, !dbg !110
  %100 = xor i64 %99, %98, !dbg !112
  %101 = and i64 %91, 1, !dbg !113
  %102 = icmp eq i64 %101, 0, !dbg !113
  %103 = select i1 %102, i64 0, i64 2567483615, !dbg !113
  %104 = xor i64 %100, %103, !dbg !114
  store i64 %104, ptr %56, align 8, !dbg !115, !tbaa !19
  %105 = lshr i64 %104, 11, !dbg !116
  %106 = and i64 %105, 4294967295, !dbg !118
  %107 = xor i64 %106, %104, !dbg !119
  store i64 %87, ptr %39, align 8, !dbg !120, !tbaa !41
  %108 = shl i64 %107, 7, !dbg !121
  %109 = and i64 %108, 2636928640, !dbg !123
  %110 = xor i64 %109, %107, !dbg !124
  %111 = shl i64 %110, 15, !dbg !125
  %112 = and i64 %111, 4022730752, !dbg !127
  %113 = xor i64 %112, %110, !dbg !128
  %114 = lshr i64 %113, 18, !dbg !129
  %115 = xor i64 %114, %113, !dbg !131
  %116 = uitofp i64 %115 to double, !dbg !132
  %117 = tail call double @llvm.fmuladd.f64(double %116, double 0x41F0000000000000, double %84), !dbg !133
  %118 = fmul double %117, 0x3BF0000000000000, !dbg !134
  %119 = fadd double %118, 0.000000e+00, !dbg !135
  %120 = fadd double %50, %119, !dbg !136
  %121 = add nuw nsw i32 %49, 1, !dbg !137
  %122 = icmp eq i32 %121, %1, !dbg !43
  br i1 %122, label %41, label %47, !dbg !44, !llvm.loop !138
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z18rnd_dice_histogramjiPi(i32 noundef %0, i32 noundef %1, ptr nocapture noundef %2) local_unnamed_addr #2 !dbg !140 {
  %4 = alloca %"class.std::__1::linear_congruential_engine", align 8
  %5 = alloca %"class.std::__1::uniform_int_distribution", align 4
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %4) #15, !dbg !141
  %6 = urem i32 %0, 2147483647, !dbg !142
  %7 = tail call i32 @llvm.umax.i32(i32 %6, i32 1), !dbg !150
  %8 = zext nneg i32 %7 to i64, !dbg !150
  store i64 %8, ptr %4, align 8, !dbg !151, !tbaa !152
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %5) #15, !dbg !154
  store i32 1, ptr %5, align 4, !dbg !155, !tbaa !161
  %9 = getelementptr inbounds %"class.std::__1::uniform_int_distribution<>::param_type", ptr %5, i64 0, i32 1, !dbg !164
  store i32 6, ptr %9, align 4, !dbg !164, !tbaa !165
  %10 = getelementptr i32, ptr %2, i64 -1, !dbg !166
  %11 = icmp sgt i32 %1, 0, !dbg !167
  br i1 %11, label %14, label %12, !dbg !168

12:                                               ; preds = %14, %3
  %13 = phi i32 [ 0, %3 ], [ %23, %14 ], !dbg !169
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %5) #15, !dbg !170
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %4) #15, !dbg !170
  ret i32 %13, !dbg !171

14:                                               ; preds = %3, %14
  %15 = phi i32 [ %23, %14 ], [ 0, %3 ]
  %16 = phi i32 [ %24, %14 ], [ 0, %3 ]
  %17 = call noundef i32 @_ZNSt3__124uniform_int_distributionIiEclINS_26linear_congruential_engineImLm48271ELm0ELm2147483647EEEEEiRT_RKNS1_10param_typeE(ptr noundef nonnull align 4 dereferenceable(8) %5, ptr noundef nonnull align 8 dereferenceable(8) %4, ptr noundef nonnull align 4 dereferenceable(8) %5), !dbg !172
  %18 = sext i32 %17 to i64, !dbg !175
  %19 = getelementptr i32, ptr %10, i64 %18, !dbg !175
  %20 = load i32, ptr %19, align 4, !dbg !176, !tbaa !177
  %21 = add nsw i32 %20, 1, !dbg !176
  store i32 %21, ptr %19, align 4, !dbg !176, !tbaa !177
  %22 = icmp slt i32 %20, %15, !dbg !178
  %23 = select i1 %22, i32 %15, i32 %21, !dbg !179
  %24 = add nuw nsw i32 %16, 1, !dbg !180
  %25 = icmp eq i32 %24, %1, !dbg !167
  br i1 %25, label %12, label %14, !dbg !168, !llvm.loop !181
}

; Function Attrs: mustprogress uwtable
define dso_local noundef double @_Z17rnd_normal_samplemi(i64 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !183 {
  %3 = alloca %"class.std::__1::mersenne_twister_engine.0", align 8
  %4 = alloca %"class.std::__1::normal_distribution", align 16
  call void @llvm.lifetime.start.p0(i64 2504, ptr nonnull %3) #15, !dbg !184
  store i64 %0, ptr %3, align 8, !dbg !185, !tbaa !19
  br label %5, !dbg !190

5:                                                ; preds = %27, %2
  %6 = phi i64 [ %0, %2 ], [ %31, %27 ], !dbg !191
  %7 = phi i64 [ 1, %2 ], [ %33, %27 ]
  %8 = lshr i64 %6, 62, !dbg !192
  %9 = xor i64 %8, %6, !dbg !195
  %10 = mul i64 %9, 6364136223846793005, !dbg !196
  %11 = add i64 %10, %7, !dbg !197
  %12 = getelementptr inbounds [312 x i64], ptr %3, i64 0, i64 %7, !dbg !198
  store i64 %11, ptr %12, align 8, !dbg !199, !tbaa !19
  %13 = add nuw nsw i64 %7, 1, !dbg !200
  %14 = lshr i64 %11, 62, !dbg !192
  %15 = xor i64 %14, %11, !dbg !195
  %16 = mul i64 %15, 6364136223846793005, !dbg !196
  %17 = add i64 %16, %13, !dbg !197
  %18 = getelementptr inbounds [312 x i64], ptr %3, i64 0, i64 %13, !dbg !198
  store i64 %17, ptr %18, align 8, !dbg !199, !tbaa !19
  %19 = add nuw nsw i64 %7, 2, !dbg !200
  %20 = lshr i64 %17, 62, !dbg !192
  %21 = xor i64 %20, %17, !dbg !195
  %22 = mul i64 %21, 6364136223846793005, !dbg !196
  %23 = add i64 %22, %19, !dbg !197
  %24 = getelementptr inbounds [312 x i64], ptr %3, i64 0, i64 %19, !dbg !198
  store i64 %23, ptr %24, align 8, !dbg !199, !tbaa !19
  %25 = add nuw nsw i64 %7, 3, !dbg !200
  %26 = icmp eq i64 %25, 312, !dbg !201
  br i1 %26, label %34, label %27, !dbg !190, !llvm.loop !202

27:                                               ; preds = %5
  %28 = lshr i64 %23, 62, !dbg !192
  %29 = xor i64 %28, %23, !dbg !195
  %30 = mul i64 %29, 6364136223846793005, !dbg !196
  %31 = add i64 %30, %25, !dbg !197
  %32 = getelementptr inbounds [312 x i64], ptr %3, i64 0, i64 %25, !dbg !198
  store i64 %31, ptr %32, align 8, !dbg !199, !tbaa !19
  %33 = add nuw nsw i64 %7, 4, !dbg !200
  br label %5

34:                                               ; preds = %5
  %35 = getelementptr inbounds %"class.std::__1::mersenne_twister_engine.0", ptr %3, i64 0, i32 1, !dbg !204
  store i64 0, ptr %35, align 8, !dbg !205, !tbaa !206
  call void @llvm.lifetime.start.p0(i64 32, ptr nonnull %4) #15, !dbg !208
  store <2 x double> <double 5.000000e+00, double 2.000000e+00>, ptr %4, align 16, !dbg !209, !tbaa !215
  %36 = getelementptr inbounds %"class.std::__1::normal_distribution", ptr %4, i64 0, i32 2, !dbg !217
  store i8 0, ptr %36, align 8, !dbg !217, !tbaa !218
  %37 = icmp sgt i32 %1, 0, !dbg !222
  br i1 %37, label %40, label %38, !dbg !223

38:                                               ; preds = %40, %34
  %39 = phi double [ 0.000000e+00, %34 ], [ %44, %40 ], !dbg !224
  call void @llvm.lifetime.end.p0(i64 32, ptr nonnull %4) #15, !dbg !225
  call void @llvm.lifetime.end.p0(i64 2504, ptr nonnull %3) #15, !dbg !225
  ret double %39, !dbg !226

40:                                               ; preds = %34, %40
  %41 = phi i32 [ %45, %40 ], [ 0, %34 ]
  %42 = phi double [ %44, %40 ], [ 0.000000e+00, %34 ]
  %43 = call noundef double @_ZNSt3__119normal_distributionIdEclINS_23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEEEdRT_RKNS1_10param_typeE(ptr noundef nonnull align 8 dereferenceable(25) %4, ptr noundef nonnull align 8 dereferenceable(2504) %3, ptr noundef nonnull align 8 dereferenceable(16) %4), !dbg !227
  %44 = fadd double %42, %43, !dbg !230
  %45 = add nuw nsw i32 %41, 1, !dbg !231
  %46 = icmp eq i32 %45, %1, !dbg !222
  br i1 %46, label %38, label %40, !dbg !223, !llvm.loop !232
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z19rnd_bernoulli_countjid(i32 noundef %0, i32 noundef %1, double noundef %2) local_unnamed_addr #2 !dbg !234 {
  %4 = alloca %"class.std::__1::subtract_with_carry_engine", align 8
  call void @llvm.lifetime.start.p0(i64 208, ptr nonnull %4) #15, !dbg !235
  %5 = icmp eq i32 %0, 0, !dbg !236
  %6 = urem i32 %0, 2147483563, !dbg !244
  %7 = tail call i32 @llvm.umax.i32(i32 %6, i32 1), !dbg !251
  %8 = zext nneg i32 %7 to i64, !dbg !251
  %9 = mul nuw nsw i64 %8, 40014, !dbg !252
  %10 = urem i64 %9, 2147483563, !dbg !257
  %11 = select i1 %5, i64 1223095858, i64 %10, !dbg !257
  %12 = mul nuw nsw i64 %11, 40014, !dbg !252
  %13 = urem i64 %12, 2147483563, !dbg !257
  %14 = mul nuw nsw i64 %13, 40014, !dbg !252
  %15 = urem i64 %14, 2147483563, !dbg !257
  %16 = mul nuw nsw i64 %15, 40014, !dbg !252
  %17 = urem i64 %16, 2147483563, !dbg !257
  %18 = insertelement <4 x i64> poison, i64 %11, i64 0, !dbg !258
  %19 = insertelement <4 x i64> %18, i64 %13, i64 1, !dbg !258
  %20 = insertelement <4 x i64> %19, i64 %15, i64 2, !dbg !258
  %21 = insertelement <4 x i64> %20, i64 %17, i64 3, !dbg !258
  %22 = and <4 x i64> %21, <i64 16777215, i64 16777215, i64 16777215, i64 16777215>, !dbg !258
  store <4 x i64> %22, ptr %4, align 8, !dbg !259, !tbaa !19
  %23 = mul nuw nsw i64 %17, 40014, !dbg !252
  %24 = getelementptr inbounds [24 x i64], ptr %4, i64 0, i64 4, !dbg !260
  %25 = urem i64 %23, 2147483563, !dbg !257
  %26 = mul nuw nsw i64 %25, 40014, !dbg !252
  %27 = urem i64 %26, 2147483563, !dbg !257
  %28 = mul nuw nsw i64 %27, 40014, !dbg !252
  %29 = urem i64 %28, 2147483563, !dbg !257
  %30 = mul nuw nsw i64 %29, 40014, !dbg !252
  %31 = urem i64 %30, 2147483563, !dbg !257
  %32 = insertelement <4 x i64> poison, i64 %25, i64 0, !dbg !258
  %33 = insertelement <4 x i64> %32, i64 %27, i64 1, !dbg !258
  %34 = insertelement <4 x i64> %33, i64 %29, i64 2, !dbg !258
  %35 = insertelement <4 x i64> %34, i64 %31, i64 3, !dbg !258
  %36 = and <4 x i64> %35, <i64 16777215, i64 16777215, i64 16777215, i64 16777215>, !dbg !258
  store <4 x i64> %36, ptr %24, align 8, !dbg !259, !tbaa !19
  %37 = mul nuw nsw i64 %31, 40014, !dbg !252
  %38 = getelementptr inbounds [24 x i64], ptr %4, i64 0, i64 8, !dbg !260
  %39 = urem i64 %37, 2147483563, !dbg !257
  %40 = mul nuw nsw i64 %39, 40014, !dbg !252
  %41 = urem i64 %40, 2147483563, !dbg !257
  %42 = mul nuw nsw i64 %41, 40014, !dbg !252
  %43 = urem i64 %42, 2147483563, !dbg !257
  %44 = mul nuw nsw i64 %43, 40014, !dbg !252
  %45 = urem i64 %44, 2147483563, !dbg !257
  %46 = insertelement <4 x i64> poison, i64 %39, i64 0, !dbg !258
  %47 = insertelement <4 x i64> %46, i64 %41, i64 1, !dbg !258
  %48 = insertelement <4 x i64> %47, i64 %43, i64 2, !dbg !258
  %49 = insertelement <4 x i64> %48, i64 %45, i64 3, !dbg !258
  %50 = and <4 x i64> %49, <i64 16777215, i64 16777215, i64 16777215, i64 16777215>, !dbg !258
  store <4 x i64> %50, ptr %38, align 8, !dbg !259, !tbaa !19
  %51 = mul nuw nsw i64 %45, 40014, !dbg !252
  %52 = getelementptr inbounds [24 x i64], ptr %4, i64 0, i64 12, !dbg !260
  %53 = urem i64 %51, 2147483563, !dbg !257
  %54 = mul nuw nsw i64 %53, 40014, !dbg !252
  %55 = urem i64 %54, 2147483563, !dbg !257
  %56 = mul nuw nsw i64 %55, 40014, !dbg !252
  %57 = urem i64 %56, 2147483563, !dbg !257
  %58 = mul nuw nsw i64 %57, 40014, !dbg !252
  %59 = urem i64 %58, 2147483563, !dbg !257
  %60 = insertelement <4 x i64> poison, i64 %53, i64 0, !dbg !258
  %61 = insertelement <4 x i64> %60, i64 %55, i64 1, !dbg !258
  %62 = insertelement <4 x i64> %61, i64 %57, i64 2, !dbg !258
  %63 = insertelement <4 x i64> %62, i64 %59, i64 3, !dbg !258
  %64 = and <4 x i64> %63, <i64 16777215, i64 16777215, i64 16777215, i64 16777215>, !dbg !258
  store <4 x i64> %64, ptr %52, align 8, !dbg !259, !tbaa !19
  %65 = mul nuw nsw i64 %59, 40014, !dbg !252
  %66 = getelementptr inbounds [24 x i64], ptr %4, i64 0, i64 16, !dbg !260
  %67 = urem i64 %65, 2147483563, !dbg !257
  %68 = mul nuw nsw i64 %67, 40014, !dbg !252
  %69 = urem i64 %68, 2147483563, !dbg !257
  %70 = mul nuw nsw i64 %69, 40014, !dbg !252
  %71 = urem i64 %70, 2147483563, !dbg !257
  %72 = mul nuw nsw i64 %71, 40014, !dbg !252
  %73 = urem i64 %72, 2147483563, !dbg !257
  %74 = insertelement <4 x i64> poison, i64 %67, i64 0, !dbg !258
  %75 = insertelement <4 x i64> %74, i64 %69, i64 1, !dbg !258
  %76 = insertelement <4 x i64> %75, i64 %71, i64 2, !dbg !258
  %77 = insertelement <4 x i64> %76, i64 %73, i64 3, !dbg !258
  %78 = and <4 x i64> %77, <i64 16777215, i64 16777215, i64 16777215, i64 16777215>, !dbg !258
  store <4 x i64> %78, ptr %66, align 8, !dbg !259, !tbaa !19
  %79 = mul nuw nsw i64 %73, 40014, !dbg !252
  %80 = urem i64 %79, 2147483563, !dbg !257
  %81 = and i64 %80, 16777215, !dbg !258
  %82 = getelementptr inbounds [24 x i64], ptr %4, i64 0, i64 20, !dbg !260
  store i64 %81, ptr %82, align 8, !dbg !259, !tbaa !19
  %83 = mul nuw nsw i64 %80, 40014, !dbg !252
  %84 = urem i64 %83, 2147483563, !dbg !257
  %85 = and i64 %84, 16777215, !dbg !258
  %86 = getelementptr inbounds [24 x i64], ptr %4, i64 0, i64 21, !dbg !260
  store i64 %85, ptr %86, align 8, !dbg !259, !tbaa !19
  %87 = mul nuw nsw i64 %84, 40014, !dbg !252
  %88 = urem i64 %87, 2147483563, !dbg !257
  %89 = and i64 %88, 16777215, !dbg !258
  %90 = getelementptr inbounds [24 x i64], ptr %4, i64 0, i64 22, !dbg !260
  store i64 %89, ptr %90, align 8, !dbg !259, !tbaa !19
  %91 = mul nuw nsw i64 %88, 40014, !dbg !252
  %92 = urem i64 %91, 2147483563, !dbg !257
  %93 = and i64 %92, 16777215, !dbg !258
  %94 = getelementptr inbounds [24 x i64], ptr %4, i64 0, i64 23, !dbg !260
  store i64 %93, ptr %94, align 8, !dbg !259, !tbaa !19
  %95 = icmp eq i64 %93, 0, !dbg !261
  %96 = zext i1 %95 to i64, !dbg !262
  %97 = getelementptr inbounds %"class.std::__1::subtract_with_carry_engine", ptr %4, i64 0, i32 1, !dbg !263
  store i64 %96, ptr %97, align 8, !dbg !264, !tbaa !265
  %98 = getelementptr inbounds %"class.std::__1::subtract_with_carry_engine", ptr %4, i64 0, i32 2, !dbg !267
  store i64 0, ptr %98, align 8, !dbg !268, !tbaa !269
  %99 = icmp sgt i32 %1, 0, !dbg !270
  br i1 %99, label %102, label %100, !dbg !271

100:                                              ; preds = %102, %3
  %101 = phi i32 [ 0, %3 ], [ %109, %102 ], !dbg !272
  call void @llvm.lifetime.end.p0(i64 208, ptr nonnull %4) #15, !dbg !273
  ret i32 %101, !dbg !274

102:                                              ; preds = %3, %102
  %103 = phi i32 [ %110, %102 ], [ 0, %3 ]
  %104 = phi i32 [ %109, %102 ], [ 0, %3 ]
  %105 = call noundef double @_ZNSt3__118generate_canonicalB8ne180100IdLm53ENS_26subtract_with_carry_engineImLm24ELm10ELm24EEEEET_RT1_(ptr noundef nonnull align 8 dereferenceable(208) %4), !dbg !275
  %106 = fadd double %105, 0.000000e+00, !dbg !285
  %107 = fcmp olt double %106, %2, !dbg !286
  %108 = zext i1 %107 to i32, !dbg !287
  %109 = add nuw nsw i32 %104, %108, !dbg !288
  %110 = add nuw nsw i32 %103, 1, !dbg !289
  %111 = icmp eq i32 %110, %1, !dbg !270
  br i1 %111, label %100, label %102, !dbg !271, !llvm.loop !290
}

; Function Attrs: mustprogress uwtable
define dso_local void @_Z11rnd_shuffleRNSt3__16vectorIiNS_9allocatorIiEEEEj(ptr nocapture noundef nonnull readonly align 8 dereferenceable(24) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !292 {
  %3 = alloca %"class.std::__1::uniform_int_distribution.12", align 8
  %4 = alloca %"class.std::__1::uniform_int_distribution<long>::param_type", align 8
  %5 = alloca %"class.std::__1::mersenne_twister_engine", align 8
  call void @llvm.lifetime.start.p0(i64 5000, ptr nonnull %5) #15, !dbg !293
  %6 = zext i32 %1 to i64, !dbg !294
  store i64 %6, ptr %5, align 8, !dbg !295, !tbaa !19
  br label %7, !dbg !298

7:                                                ; preds = %32, %2
  %8 = phi i64 [ %6, %2 ], [ %37, %32 ], !dbg !299
  %9 = phi i64 [ 1, %2 ], [ %39, %32 ]
  %10 = lshr i64 %8, 30, !dbg !300
  %11 = xor i64 %10, %8, !dbg !302
  %12 = mul nuw nsw i64 %11, 1812433253, !dbg !303
  %13 = add nuw i64 %12, %9, !dbg !304
  %14 = and i64 %13, 4294967295, !dbg !305
  %15 = getelementptr inbounds [624 x i64], ptr %5, i64 0, i64 %9, !dbg !306
  store i64 %14, ptr %15, align 8, !dbg !307, !tbaa !19
  %16 = add nuw nsw i64 %9, 1, !dbg !308
  %17 = lshr i64 %14, 30, !dbg !300
  %18 = xor i64 %17, %13, !dbg !302
  %19 = mul i64 %18, 1812433253, !dbg !303
  %20 = add i64 %19, %16, !dbg !304
  %21 = and i64 %20, 4294967295, !dbg !305
  %22 = getelementptr inbounds [624 x i64], ptr %5, i64 0, i64 %16, !dbg !306
  store i64 %21, ptr %22, align 8, !dbg !307, !tbaa !19
  %23 = add nuw nsw i64 %9, 2, !dbg !308
  %24 = lshr i64 %21, 30, !dbg !300
  %25 = xor i64 %24, %20, !dbg !302
  %26 = mul i64 %25, 1812433253, !dbg !303
  %27 = add i64 %26, %23, !dbg !304
  %28 = and i64 %27, 4294967295, !dbg !305
  %29 = getelementptr inbounds [624 x i64], ptr %5, i64 0, i64 %23, !dbg !306
  store i64 %28, ptr %29, align 8, !dbg !307, !tbaa !19
  %30 = add nuw nsw i64 %9, 3, !dbg !308
  %31 = icmp eq i64 %30, 624, !dbg !309
  br i1 %31, label %40, label %32, !dbg !298, !llvm.loop !310

32:                                               ; preds = %7
  %33 = lshr i64 %28, 30, !dbg !300
  %34 = xor i64 %33, %27, !dbg !302
  %35 = mul i64 %34, 1812433253, !dbg !303
  %36 = add i64 %35, %30, !dbg !304
  %37 = and i64 %36, 4294967295, !dbg !305
  %38 = getelementptr inbounds [624 x i64], ptr %5, i64 0, i64 %30, !dbg !306
  store i64 %37, ptr %38, align 8, !dbg !307, !tbaa !19
  %39 = add nuw nsw i64 %9, 4, !dbg !308
  br label %7

40:                                               ; preds = %7
  %41 = getelementptr inbounds %"class.std::__1::mersenne_twister_engine", ptr %5, i64 0, i32 1, !dbg !312
  store i64 0, ptr %41, align 8, !dbg !313, !tbaa !41
  %42 = load ptr, ptr %0, align 8, !dbg !314, !tbaa !318
  %43 = getelementptr inbounds %"class.std::__1::vector", ptr %0, i64 0, i32 1, !dbg !323
  %44 = load ptr, ptr %43, align 8, !dbg !323, !tbaa !326
  %45 = ptrtoint ptr %44 to i64, !dbg !327
  %46 = ptrtoint ptr %42 to i64, !dbg !327
  %47 = sub i64 %45, %46, !dbg !327
  %48 = ashr exact i64 %47, 2, !dbg !327
  %49 = icmp sgt i64 %48, 1, !dbg !336
  br i1 %49, label %50, label %70, !dbg !337

50:                                               ; preds = %40
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %3) #15, !dbg !338
  store i64 0, ptr %3, align 8, !dbg !339, !tbaa !346
  %51 = getelementptr inbounds %"class.std::__1::uniform_int_distribution<long>::param_type", ptr %3, i64 0, i32 1, !dbg !348
  store i64 9223372036854775807, ptr %51, align 8, !dbg !348, !tbaa !349
  %52 = getelementptr inbounds i32, ptr %44, i64 -1, !dbg !350
  %53 = icmp ugt ptr %52, %42, !dbg !353
  br i1 %53, label %54, label %69, !dbg !356

54:                                               ; preds = %50
  %55 = getelementptr inbounds %"class.std::__1::uniform_int_distribution<long>::param_type", ptr %4, i64 0, i32 1
  br label %56, !dbg !356

56:                                               ; preds = %66, %54
  %57 = phi i64 [ %48, %54 ], [ %59, %66 ]
  %58 = phi ptr [ %42, %54 ], [ %67, %66 ]
  %59 = add nsw i64 %57, -1, !dbg !357
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %4) #15, !dbg !358
  store i64 0, ptr %4, align 8, !dbg !359, !tbaa !346
  store i64 %59, ptr %55, align 8, !dbg !361, !tbaa !349
  %60 = call noundef i64 @_ZNSt3__124uniform_int_distributionIlEclINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEElRT_RKNS1_10param_typeE(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(5000) %5, ptr noundef nonnull align 8 dereferenceable(16) %4), !dbg !362
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %4) #15, !dbg !362
  %61 = icmp eq i64 %60, 0, !dbg !363
  br i1 %61, label %66, label %62, !dbg !364

62:                                               ; preds = %56
  %63 = getelementptr inbounds i32, ptr %58, i64 %60, !dbg !365
  %64 = load i32, ptr %58, align 4, !dbg !370, !tbaa !177
  %65 = load i32, ptr %63, align 4, !dbg !380, !tbaa !177
  store i32 %65, ptr %58, align 4, !dbg !381, !tbaa !177
  store i32 %64, ptr %63, align 4, !dbg !382, !tbaa !177
  br label %66, !dbg !383

66:                                               ; preds = %62, %56
  %67 = getelementptr inbounds i32, ptr %58, i64 1, !dbg !384
  %68 = icmp ult ptr %67, %52, !dbg !353
  br i1 %68, label %56, label %69, !dbg !356, !llvm.loop !387

69:                                               ; preds = %66, %50
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %3) #15, !dbg !389
  br label %70, !dbg !389

70:                                               ; preds = %40, %69
  call void @llvm.lifetime.end.p0(i64 5000, ptr nonnull %5) #15, !dbg !390
  ret void, !dbg !390
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z12rnd_discretej(i32 noundef %0) local_unnamed_addr #2 personality ptr @__gxx_personality_v0 !dbg !391 {
  %2 = alloca %"class.std::__1::mersenne_twister_engine", align 8
  %3 = alloca %"class.std::__1::discrete_distribution", align 8
  call void @llvm.lifetime.start.p0(i64 5000, ptr nonnull %2) #15, !dbg !392
  %4 = zext i32 %0 to i64, !dbg !393
  store i64 %4, ptr %2, align 8, !dbg !394, !tbaa !19
  br label %5, !dbg !397

5:                                                ; preds = %30, %1
  %6 = phi i64 [ %4, %1 ], [ %35, %30 ], !dbg !398
  %7 = phi i64 [ 1, %1 ], [ %37, %30 ]
  %8 = lshr i64 %6, 30, !dbg !399
  %9 = xor i64 %8, %6, !dbg !401
  %10 = mul nuw nsw i64 %9, 1812433253, !dbg !402
  %11 = add nuw i64 %10, %7, !dbg !403
  %12 = and i64 %11, 4294967295, !dbg !404
  %13 = getelementptr inbounds [624 x i64], ptr %2, i64 0, i64 %7, !dbg !405
  store i64 %12, ptr %13, align 8, !dbg !406, !tbaa !19
  %14 = add nuw nsw i64 %7, 1, !dbg !407
  %15 = lshr i64 %12, 30, !dbg !399
  %16 = xor i64 %15, %11, !dbg !401
  %17 = mul i64 %16, 1812433253, !dbg !402
  %18 = add i64 %17, %14, !dbg !403
  %19 = and i64 %18, 4294967295, !dbg !404
  %20 = getelementptr inbounds [624 x i64], ptr %2, i64 0, i64 %14, !dbg !405
  store i64 %19, ptr %20, align 8, !dbg !406, !tbaa !19
  %21 = add nuw nsw i64 %7, 2, !dbg !407
  %22 = lshr i64 %19, 30, !dbg !399
  %23 = xor i64 %22, %18, !dbg !401
  %24 = mul i64 %23, 1812433253, !dbg !402
  %25 = add i64 %24, %21, !dbg !403
  %26 = and i64 %25, 4294967295, !dbg !404
  %27 = getelementptr inbounds [624 x i64], ptr %2, i64 0, i64 %21, !dbg !405
  store i64 %26, ptr %27, align 8, !dbg !406, !tbaa !19
  %28 = add nuw nsw i64 %7, 3, !dbg !407
  %29 = icmp eq i64 %28, 624, !dbg !408
  br i1 %29, label %38, label %30, !dbg !397, !llvm.loop !409

30:                                               ; preds = %5
  %31 = lshr i64 %26, 30, !dbg !399
  %32 = xor i64 %31, %25, !dbg !401
  %33 = mul i64 %32, 1812433253, !dbg !402
  %34 = add i64 %33, %28, !dbg !403
  %35 = and i64 %34, 4294967295, !dbg !404
  %36 = getelementptr inbounds [624 x i64], ptr %2, i64 0, i64 %28, !dbg !405
  store i64 %35, ptr %36, align 8, !dbg !406, !tbaa !19
  %37 = add nuw nsw i64 %7, 4, !dbg !407
  br label %5

38:                                               ; preds = %5
  %39 = getelementptr inbounds %"class.std::__1::mersenne_twister_engine", ptr %2, i64 0, i32 1, !dbg !411
  store i64 0, ptr %39, align 8, !dbg !412, !tbaa !41
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #15, !dbg !413
  %40 = getelementptr inbounds %"class.std::__1::vector.2", ptr %3, i64 0, i32 1, !dbg !414
  %41 = tail call noalias noundef nonnull dereferenceable(32) ptr @_Znwm(i64 noundef 32) #16, !dbg !422
  %42 = getelementptr inbounds %"class.std::__1::vector.2", ptr %3, i64 0, i32 2, !dbg !438
  store ptr %41, ptr %3, align 8, !dbg !439, !tbaa !440
  %43 = getelementptr inbounds i8, ptr %41, i64 32, !dbg !444
  store ptr %43, ptr %42, align 8, !dbg !445, !tbaa !446
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %41, ptr noundef nonnull align 8 dereferenceable(32) @constinit, i64 32, i1 false), !dbg !447
  store ptr %43, ptr %40, align 8, !dbg !472, !tbaa !475
  invoke void @_ZNSt3__121discrete_distributionIiE10param_type6__initEv(ptr noundef nonnull align 8 dereferenceable(24) %3)
          to label %51 unwind label %47, !dbg !476

44:                                               ; preds = %47
  store ptr %49, ptr %40, align 8, !dbg !477, !tbaa !475
  call void @_ZdlPv(ptr noundef nonnull %49) #17, !dbg !477
  br label %45, !dbg !477

45:                                               ; preds = %44, %47, %63
  %46 = phi { ptr, i32 } [ %59, %63 ], [ %48, %47 ], [ %48, %44 ]
  resume { ptr, i32 } %46, !dbg !478

47:                                               ; preds = %38
  %48 = landingpad { ptr, i32 }
          cleanup, !dbg !479
  %49 = load ptr, ptr %3, align 8, !dbg !480, !tbaa !440
  %50 = icmp eq ptr %49, null, !dbg !485
  br i1 %50, label %45, label %44, !dbg !486

51:                                               ; preds = %38
  %52 = invoke noundef i32 @_ZNSt3__121discrete_distributionIiEclINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEEiRT_RKNS1_10param_typeE(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef nonnull align 8 dereferenceable(5000) %2, ptr noundef nonnull align 8 dereferenceable(24) %3)
          to label %53 unwind label %58, !dbg !487

53:                                               ; preds = %51
  %54 = load ptr, ptr %3, align 8, !dbg !490, !tbaa !440
  %55 = icmp eq ptr %54, null, !dbg !497
  br i1 %55, label %57, label %56, !dbg !498

56:                                               ; preds = %53
  store ptr %54, ptr %40, align 8, !dbg !499, !tbaa !475
  call void @_ZdlPv(ptr noundef nonnull %54) #17, !dbg !504
  br label %57, !dbg !516

57:                                               ; preds = %53, %56
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #15, !dbg !517
  call void @llvm.lifetime.end.p0(i64 5000, ptr nonnull %2) #15, !dbg !517
  ret i32 %52, !dbg !517

58:                                               ; preds = %51
  %59 = landingpad { ptr, i32 }
          cleanup, !dbg !517
  %60 = load ptr, ptr %3, align 8, !dbg !518, !tbaa !440
  %61 = icmp eq ptr %60, null, !dbg !523
  br i1 %61, label %63, label %62, !dbg !524

62:                                               ; preds = %58
  store ptr %60, ptr %40, align 8, !dbg !525, !tbaa !475
  call void @_ZdlPv(ptr noundef nonnull %60) #17, !dbg !528
  br label %63, !dbg !534

63:                                               ; preds = %58, %62
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #15, !dbg !517
  call void @llvm.lifetime.end.p0(i64 5000, ptr nonnull %2) #15, !dbg !517
  br label %45
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

declare i32 @__gxx_personality_v0(...)

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) local_unnamed_addr #4 comdat {
  %2 = tail call ptr @__cxa_begin_catch(ptr %0) #15
  tail call void @_ZSt9terminatev() #18
  unreachable
}

declare ptr @__cxa_begin_catch(ptr) local_unnamed_addr

declare void @_ZSt9terminatev() local_unnamed_addr

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #6

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i32 @_ZNSt3__124uniform_int_distributionIiEclINS_26linear_congruential_engineImLm48271ELm0ELm2147483647EEEEEiRT_RKNS1_10param_typeE(ptr noundef nonnull align 4 dereferenceable(8) %0, ptr noundef nonnull align 8 dereferenceable(8) %1, ptr noundef nonnull align 4 dereferenceable(8) %2) local_unnamed_addr #2 comdat align 2 !dbg !535 {
  %4 = getelementptr inbounds %"class.std::__1::uniform_int_distribution<>::param_type", ptr %2, i64 0, i32 1, !dbg !536
  %5 = load i32, ptr %4, align 4, !dbg !536, !tbaa !165
  %6 = load i32, ptr %2, align 4, !dbg !539, !tbaa !161
  %7 = sub i32 %5, %6, !dbg !542
  %8 = add i32 %7, 1, !dbg !543
  %9 = icmp eq i32 %5, %6, !dbg !544
  br i1 %9, label %410, label %10, !dbg !545

10:                                               ; preds = %3
  %11 = icmp eq i32 %8, 0, !dbg !546
  br i1 %11, label %12, label %33, !dbg !547

12:                                               ; preds = %10
  %13 = load i64, ptr %1, align 8, !tbaa !152
  br label %14, !dbg !548

14:                                               ; preds = %14, %12
  %15 = phi i64 [ %13, %12 ], [ %17, %14 ], !dbg !553
  %16 = mul i64 %15, 48271, !dbg !556
  %17 = urem i64 %16, 2147483647, !dbg !559
  %18 = add nsw i64 %17, -1, !dbg !560
  %19 = icmp ult i64 %18, 2147418112, !dbg !561
  br i1 %19, label %20, label %14, !dbg !562, !llvm.loop !563

20:                                               ; preds = %14
  %21 = trunc i64 %18 to i32, !dbg !565
  br label %22, !dbg !548

22:                                               ; preds = %22, %20
  %23 = phi i64 [ %17, %20 ], [ %25, %22 ], !dbg !553
  %24 = mul nuw nsw i64 %23, 48271, !dbg !556
  %25 = urem i64 %24, 2147483647, !dbg !559
  %26 = add nsw i64 %25, -1, !dbg !560
  %27 = icmp ult i64 %26, 2147418112, !dbg !561
  br i1 %27, label %28, label %22, !dbg !562, !llvm.loop !563

28:                                               ; preds = %22
  %29 = shl i32 %21, 16, !dbg !566
  %30 = trunc i64 %26 to i32, !dbg !565
  %31 = and i32 %30, 65535, !dbg !565
  %32 = or disjoint i32 %31, %29, !dbg !565
  store i64 %25, ptr %1, align 8, !tbaa !152
  br label %410, !dbg !567

33:                                               ; preds = %10
  %34 = tail call noundef i32 @llvm.ctlz.i32(i32 %8, i1 true), !range !568
  %35 = zext nneg i32 %34 to i64, !dbg !569
  %36 = lshr i32 2147483647, %34, !dbg !570
  %37 = and i32 %36, %8, !dbg !571
  %38 = icmp eq i32 %37, 0, !dbg !572
  %39 = select i1 %38, i64 31, i64 32, !dbg !573
  %40 = sub nuw nsw i64 %39, %35, !dbg !574
  %41 = freeze i64 %40, !dbg !575
  %42 = icmp ugt i64 %41, 29, !dbg !578
  %43 = zext i1 %42 to i64, !dbg !578
  %44 = add i64 %41, -30, !dbg !575
  %45 = icmp ult i64 %41, 30, !dbg !575
  %46 = select i1 %45, i64 %41, i64 %44, !dbg !575
  %47 = icmp ne i64 %46, 0, !dbg !579
  %48 = zext i1 %47 to i64, !dbg !580
  %49 = add nuw nsw i64 %48, %43, !dbg !581
  %50 = trunc i64 %41 to i8, !dbg !582
  %51 = trunc i64 %49 to i8, !dbg !582
  %52 = udiv i8 %50, %51, !dbg !582
  %53 = zext i8 %52 to i64, !dbg !582
  %54 = shl nsw i64 -1, %53, !dbg !583
  %55 = and i64 %54, 2147483646, !dbg !583
  %56 = sub nuw nsw i64 2147483646, %55, !dbg !584
  %57 = trunc i64 %55 to i32, !dbg !585
  %58 = trunc i64 %49 to i32, !dbg !585
  %59 = udiv i32 %57, %58, !dbg !585
  %60 = zext nneg i32 %59 to i64, !dbg !585
  %61 = icmp ugt i64 %56, %60, !dbg !586
  br i1 %61, label %62, label %69, !dbg !587

62:                                               ; preds = %33
  %63 = add nuw nsw i64 %49, 1, !dbg !588
  %64 = trunc i64 %63 to i8, !dbg !589
  %65 = udiv i8 %50, %64, !dbg !589
  %66 = zext i8 %65 to i64, !dbg !589
  %67 = shl nsw i64 -1, %66, !dbg !590
  %68 = and i64 %67, 2147483646, !dbg !590
  br label %69, !dbg !591

69:                                               ; preds = %62, %33
  %70 = phi i8 [ %64, %62 ], [ %51, %33 ], !dbg !592
  %71 = phi i64 [ %63, %62 ], [ %49, %33 ], !dbg !593
  %72 = phi i64 [ %66, %62 ], [ %53, %33 ], !dbg !593
  %73 = phi i64 [ %68, %62 ], [ %55, %33 ], !dbg !593
  %74 = freeze i64 %72
  %75 = urem i8 %50, %70, !dbg !592
  %76 = zext nneg i8 %75 to i64, !dbg !592
  %77 = sub nsw i64 %71, %76, !dbg !594
  %78 = add nuw nsw i64 %74, 1, !dbg !595
  %79 = lshr i64 1073741823, %74, !dbg !596
  %80 = shl nuw nsw i64 %79, %78, !dbg !597
  %81 = icmp eq i64 %74, 0, !dbg !598
  %82 = sub nuw nsw i64 64, %74, !dbg !599
  %83 = lshr i64 -1, %82, !dbg !599
  %84 = select i1 %81, i64 0, i64 %83, !dbg !599
  %85 = xor i64 %74, 63, !dbg !600
  %86 = lshr i64 -1, %85, !dbg !600
  %87 = icmp eq i64 %77, 0
  %88 = icmp ult i64 %77, %71
  %89 = load i64, ptr %1, align 8, !tbaa !152
  %90 = icmp ult i64 %74, 32
  %91 = trunc i64 %74 to i32
  %92 = icmp ult i64 %74, 31
  %93 = add nuw nsw i32 %91, 1
  br i1 %87, label %94, label %136, !dbg !601

94:                                               ; preds = %69
  br i1 %88, label %95, label %407, !dbg !604

95:                                               ; preds = %94
  br i1 %92, label %96, label %118, !dbg !605

96:                                               ; preds = %95, %113
  %97 = phi i64 [ %103, %113 ], [ %89, %95 ]
  %98 = phi i32 [ %114, %113 ], [ 0, %95 ]
  %99 = phi i64 [ %115, %113 ], [ 0, %95 ]
  br label %100, !dbg !606

100:                                              ; preds = %100, %96
  %101 = phi i64 [ %97, %96 ], [ %103, %100 ], !dbg !607
  %102 = mul i64 %101, 48271, !dbg !609
  %103 = urem i64 %102, 2147483647, !dbg !611
  %104 = add nsw i64 %103, -1, !dbg !612
  %105 = icmp ult i64 %104, %80, !dbg !613
  br i1 %105, label %106, label %100, !dbg !614, !llvm.loop !615

106:                                              ; preds = %100
  %107 = shl i32 %98, %93, !dbg !605
  %108 = and i64 %104, %86, !dbg !617
  %109 = trunc i64 %108 to i32, !dbg !618
  %110 = add i32 %107, %109, !dbg !618
  %111 = add nuw i64 %99, 1, !dbg !619
  %112 = icmp eq i64 %111, %71, !dbg !620
  br i1 %112, label %116, label %113, !dbg !604

113:                                              ; preds = %106, %116
  %114 = phi i32 [ %110, %106 ], [ 0, %116 ]
  %115 = phi i64 [ %111, %106 ], [ 0, %116 ]
  br label %96, !dbg !606, !llvm.loop !621

116:                                              ; preds = %106
  %117 = icmp ult i32 %110, %8, !dbg !624
  br i1 %117, label %404, label %113, !dbg !625

118:                                              ; preds = %95, %130
  %119 = phi i64 [ %124, %130 ], [ %89, %95 ]
  %120 = phi i64 [ %131, %130 ], [ 0, %95 ]
  br label %121, !dbg !606

121:                                              ; preds = %121, %118
  %122 = phi i64 [ %119, %118 ], [ %124, %121 ], !dbg !607
  %123 = mul i64 %122, 48271, !dbg !609
  %124 = urem i64 %123, 2147483647, !dbg !611
  %125 = add nsw i64 %124, -1, !dbg !612
  %126 = icmp ult i64 %125, %80, !dbg !613
  br i1 %126, label %127, label %121, !dbg !614, !llvm.loop !626

127:                                              ; preds = %121
  %128 = add nuw i64 %120, 1, !dbg !619
  %129 = icmp eq i64 %128, %71, !dbg !620
  br i1 %129, label %132, label %130, !dbg !604

130:                                              ; preds = %127, %132
  %131 = phi i64 [ %128, %127 ], [ 0, %132 ]
  br label %118, !dbg !606, !llvm.loop !621

132:                                              ; preds = %127
  %133 = and i64 %125, %86
  %134 = trunc i64 %133 to i32
  %135 = icmp ugt i32 %8, %134, !dbg !624
  br i1 %135, label %404, label %130, !dbg !625

136:                                              ; preds = %69
  br i1 %88, label %137, label %363, !dbg !604

137:                                              ; preds = %136
  %138 = xor i64 %76, -1, !dbg !601
  %139 = add nsw i64 %71, %138, !dbg !601
  %140 = add nsw i64 %76, -1, !dbg !604
  %141 = and i64 %77, 3
  %142 = icmp ult i64 %139, 3
  %143 = and i64 %77, -4
  %144 = icmp eq i64 %141, 0
  %145 = and i64 %77, 1
  %146 = icmp eq i64 %139, 0
  %147 = and i64 %77, -2
  %148 = icmp eq i64 %145, 0
  %149 = and i64 %76, 3
  %150 = icmp eq i64 %149, 0
  %151 = icmp ult i64 %140, 3
  %152 = and i64 %76, 1
  %153 = icmp eq i64 %152, 0
  %154 = add nuw nsw i64 %77, 1
  %155 = icmp eq i64 %140, 0
  br label %156, !dbg !622

156:                                              ; preds = %137, %359
  %157 = phi i64 [ %360, %359 ], [ %89, %137 ]
  br i1 %90, label %159, label %158, !dbg !627

158:                                              ; preds = %156
  br i1 %142, label %190, label %160, !dbg !601

159:                                              ; preds = %156
  br i1 %146, label %239, label %211, !dbg !601

160:                                              ; preds = %158, %187
  %161 = phi i64 [ %184, %187 ], [ %157, %158 ]
  %162 = phi i64 [ %188, %187 ], [ 0, %158 ]
  br label %163, !dbg !628

163:                                              ; preds = %163, %160
  %164 = phi i64 [ %161, %160 ], [ %166, %163 ], !dbg !629
  %165 = mul i64 %164, 48271, !dbg !631
  %166 = urem i64 %165, 2147483647, !dbg !633
  %167 = add nsw i64 %166, -1, !dbg !634
  %168 = icmp ult i64 %167, %73, !dbg !635
  br i1 %168, label %169, label %163, !dbg !636, !llvm.loop !637

169:                                              ; preds = %163, %169
  %170 = phi i64 [ %172, %169 ], [ %166, %163 ], !dbg !629
  %171 = mul nuw nsw i64 %170, 48271, !dbg !631
  %172 = urem i64 %171, 2147483647, !dbg !633
  %173 = add nsw i64 %172, -1, !dbg !634
  %174 = icmp ult i64 %173, %73, !dbg !635
  br i1 %174, label %175, label %169, !dbg !636, !llvm.loop !637

175:                                              ; preds = %169, %175
  %176 = phi i64 [ %178, %175 ], [ %172, %169 ], !dbg !629
  %177 = mul nuw nsw i64 %176, 48271, !dbg !631
  %178 = urem i64 %177, 2147483647, !dbg !633
  %179 = add nsw i64 %178, -1, !dbg !634
  %180 = icmp ult i64 %179, %73, !dbg !635
  br i1 %180, label %181, label %175, !dbg !636, !llvm.loop !637

181:                                              ; preds = %175, %181
  %182 = phi i64 [ %184, %181 ], [ %178, %175 ], !dbg !629
  %183 = mul nuw nsw i64 %182, 48271, !dbg !631
  %184 = urem i64 %183, 2147483647, !dbg !633
  %185 = add nsw i64 %184, -1, !dbg !634
  %186 = icmp ult i64 %185, %73, !dbg !635
  br i1 %186, label %187, label %181, !dbg !636, !llvm.loop !637

187:                                              ; preds = %181
  %188 = add i64 %162, 4, !dbg !601
  %189 = icmp eq i64 %188, %143, !dbg !601
  br i1 %189, label %190, label %160, !dbg !601, !llvm.loop !639

190:                                              ; preds = %187, %158
  %191 = phi i64 [ undef, %158 ], [ %184, %187 ]
  %192 = phi i64 [ undef, %158 ], [ %185, %187 ]
  %193 = phi i64 [ %157, %158 ], [ %184, %187 ]
  br i1 %144, label %206, label %194, !dbg !628

194:                                              ; preds = %190, %203
  %195 = phi i64 [ %200, %203 ], [ %193, %190 ]
  %196 = phi i64 [ %204, %203 ], [ 0, %190 ]
  br label %197, !dbg !628

197:                                              ; preds = %197, %194
  %198 = phi i64 [ %195, %194 ], [ %200, %197 ], !dbg !629
  %199 = mul i64 %198, 48271, !dbg !631
  %200 = urem i64 %199, 2147483647, !dbg !633
  %201 = add nsw i64 %200, -1, !dbg !634
  %202 = icmp ult i64 %201, %73, !dbg !635
  br i1 %202, label %203, label %197, !dbg !636, !llvm.loop !637

203:                                              ; preds = %197
  %204 = add i64 %196, 1, !dbg !601
  %205 = icmp eq i64 %204, %141, !dbg !601
  br i1 %205, label %206, label %194, !dbg !601, !llvm.loop !641

206:                                              ; preds = %203, %190
  %207 = phi i64 [ %191, %190 ], [ %200, %203 ], !dbg !633
  %208 = phi i64 [ %192, %190 ], [ %201, %203 ], !dbg !634
  %209 = and i64 %208, %84
  %210 = trunc i64 %209 to i32
  br label %255

211:                                              ; preds = %159, %232
  %212 = phi i64 [ %229, %232 ], [ %157, %159 ]
  %213 = phi i32 [ %236, %232 ], [ 0, %159 ]
  %214 = phi i64 [ %237, %232 ], [ 0, %159 ]
  br label %215, !dbg !628

215:                                              ; preds = %215, %211
  %216 = phi i64 [ %212, %211 ], [ %218, %215 ], !dbg !629
  %217 = mul i64 %216, 48271, !dbg !631
  %218 = urem i64 %217, 2147483647, !dbg !633
  %219 = add nsw i64 %218, -1, !dbg !634
  %220 = icmp ult i64 %219, %73, !dbg !635
  br i1 %220, label %221, label %215, !dbg !636, !llvm.loop !643

221:                                              ; preds = %215
  %222 = shl i32 %213, %91, !dbg !627
  %223 = and i64 %219, %84, !dbg !644
  %224 = trunc i64 %223 to i32, !dbg !645
  %225 = add i32 %222, %224, !dbg !645
  br label %226, !dbg !628

226:                                              ; preds = %226, %221
  %227 = phi i64 [ %218, %221 ], [ %229, %226 ], !dbg !629
  %228 = mul nuw nsw i64 %227, 48271, !dbg !631
  %229 = urem i64 %228, 2147483647, !dbg !633
  %230 = add nsw i64 %229, -1, !dbg !634
  %231 = icmp ult i64 %230, %73, !dbg !635
  br i1 %231, label %232, label %226, !dbg !636, !llvm.loop !643

232:                                              ; preds = %226
  %233 = shl i32 %225, %91, !dbg !627
  %234 = and i64 %230, %84, !dbg !644
  %235 = trunc i64 %234 to i32, !dbg !645
  %236 = add i32 %233, %235, !dbg !645
  %237 = add i64 %214, 2, !dbg !601
  %238 = icmp eq i64 %237, %147, !dbg !601
  br i1 %238, label %239, label %211, !dbg !601, !llvm.loop !646

239:                                              ; preds = %232, %159
  %240 = phi i32 [ undef, %159 ], [ %236, %232 ]
  %241 = phi i64 [ undef, %159 ], [ %229, %232 ]
  %242 = phi i64 [ %157, %159 ], [ %229, %232 ]
  %243 = phi i32 [ 0, %159 ], [ %236, %232 ]
  br i1 %148, label %255, label %244, !dbg !628

244:                                              ; preds = %239, %244
  %245 = phi i64 [ %247, %244 ], [ %242, %239 ], !dbg !629
  %246 = mul i64 %245, 48271, !dbg !631
  %247 = urem i64 %246, 2147483647, !dbg !633
  %248 = add nsw i64 %247, -1, !dbg !634
  %249 = icmp ult i64 %248, %73, !dbg !635
  br i1 %249, label %250, label %244, !dbg !636, !llvm.loop !643

250:                                              ; preds = %244
  %251 = shl i32 %243, %91, !dbg !627
  %252 = and i64 %248, %84, !dbg !644
  %253 = trunc i64 %252 to i32, !dbg !645
  %254 = add i32 %251, %253, !dbg !645
  br label %255, !dbg !605

255:                                              ; preds = %250, %239, %206
  %256 = phi i64 [ %207, %206 ], [ %241, %239 ], [ %247, %250 ]
  %257 = phi i32 [ %210, %206 ], [ %240, %239 ], [ %254, %250 ]
  br i1 %92, label %278, label %258, !dbg !605

258:                                              ; preds = %255
  br i1 %150, label %273, label %259, !dbg !604

259:                                              ; preds = %258, %269
  %260 = phi i64 [ %266, %269 ], [ %256, %258 ]
  %261 = phi i64 [ %270, %269 ], [ %77, %258 ]
  %262 = phi i64 [ %271, %269 ], [ 0, %258 ]
  br label %263, !dbg !606

263:                                              ; preds = %263, %259
  %264 = phi i64 [ %260, %259 ], [ %266, %263 ], !dbg !607
  %265 = mul nuw nsw i64 %264, 48271, !dbg !609
  %266 = urem i64 %265, 2147483647, !dbg !611
  %267 = add nsw i64 %266, -1, !dbg !612
  %268 = icmp ult i64 %267, %80, !dbg !613
  br i1 %268, label %269, label %263, !dbg !614, !llvm.loop !626

269:                                              ; preds = %263
  %270 = add nuw i64 %261, 1, !dbg !619
  %271 = add i64 %262, 1, !dbg !604
  %272 = icmp eq i64 %271, %149, !dbg !604
  br i1 %272, label %273, label %259, !dbg !604, !llvm.loop !647

273:                                              ; preds = %269, %258
  %274 = phi i64 [ undef, %258 ], [ %266, %269 ]
  %275 = phi i64 [ undef, %258 ], [ %267, %269 ]
  %276 = phi i64 [ %256, %258 ], [ %266, %269 ]
  %277 = phi i64 [ %77, %258 ], [ %270, %269 ]
  br i1 %151, label %326, label %296, !dbg !604

278:                                              ; preds = %255
  br i1 %153, label %290, label %279, !dbg !604

279:                                              ; preds = %278, %279
  %280 = phi i64 [ %282, %279 ], [ %256, %278 ], !dbg !607
  %281 = mul nuw nsw i64 %280, 48271, !dbg !609
  %282 = urem i64 %281, 2147483647, !dbg !611
  %283 = add nsw i64 %282, -1, !dbg !612
  %284 = icmp ult i64 %283, %80, !dbg !613
  br i1 %284, label %285, label %279, !dbg !614, !llvm.loop !615

285:                                              ; preds = %279
  %286 = shl i32 %257, %93, !dbg !605
  %287 = and i64 %283, %86, !dbg !617
  %288 = trunc i64 %287 to i32, !dbg !618
  %289 = add i32 %286, %288, !dbg !618
  br label %290, !dbg !604

290:                                              ; preds = %285, %278
  %291 = phi i32 [ undef, %278 ], [ %289, %285 ]
  %292 = phi i64 [ undef, %278 ], [ %282, %285 ]
  %293 = phi i64 [ %256, %278 ], [ %282, %285 ]
  %294 = phi i32 [ %257, %278 ], [ %289, %285 ]
  %295 = phi i64 [ %77, %278 ], [ %154, %285 ]
  br i1 %155, label %359, label %331, !dbg !604

296:                                              ; preds = %273, %323
  %297 = phi i64 [ %320, %323 ], [ %276, %273 ]
  %298 = phi i64 [ %324, %323 ], [ %277, %273 ]
  br label %299, !dbg !606

299:                                              ; preds = %299, %296
  %300 = phi i64 [ %297, %296 ], [ %302, %299 ], !dbg !607
  %301 = mul nuw nsw i64 %300, 48271, !dbg !609
  %302 = urem i64 %301, 2147483647, !dbg !611
  %303 = add nsw i64 %302, -1, !dbg !612
  %304 = icmp ult i64 %303, %80, !dbg !613
  br i1 %304, label %305, label %299, !dbg !614, !llvm.loop !626

305:                                              ; preds = %299, %305
  %306 = phi i64 [ %308, %305 ], [ %302, %299 ], !dbg !607
  %307 = mul nuw nsw i64 %306, 48271, !dbg !609
  %308 = urem i64 %307, 2147483647, !dbg !611
  %309 = add nsw i64 %308, -1, !dbg !612
  %310 = icmp ult i64 %309, %80, !dbg !613
  br i1 %310, label %311, label %305, !dbg !614, !llvm.loop !626

311:                                              ; preds = %305, %311
  %312 = phi i64 [ %314, %311 ], [ %308, %305 ], !dbg !607
  %313 = mul nuw nsw i64 %312, 48271, !dbg !609
  %314 = urem i64 %313, 2147483647, !dbg !611
  %315 = add nsw i64 %314, -1, !dbg !612
  %316 = icmp ult i64 %315, %80, !dbg !613
  br i1 %316, label %317, label %311, !dbg !614, !llvm.loop !626

317:                                              ; preds = %311, %317
  %318 = phi i64 [ %320, %317 ], [ %314, %311 ], !dbg !607
  %319 = mul nuw nsw i64 %318, 48271, !dbg !609
  %320 = urem i64 %319, 2147483647, !dbg !611
  %321 = add nsw i64 %320, -1, !dbg !612
  %322 = icmp ult i64 %321, %80, !dbg !613
  br i1 %322, label %323, label %317, !dbg !614, !llvm.loop !626

323:                                              ; preds = %317
  %324 = add nuw i64 %298, 4, !dbg !619
  %325 = icmp eq i64 %324, %71, !dbg !620
  br i1 %325, label %326, label %296, !dbg !604, !llvm.loop !648

326:                                              ; preds = %323, %273
  %327 = phi i64 [ %274, %273 ], [ %320, %323 ], !dbg !611
  %328 = phi i64 [ %275, %273 ], [ %321, %323 ], !dbg !612
  %329 = and i64 %328, %86
  %330 = trunc i64 %329 to i32
  br label %359

331:                                              ; preds = %290, %352
  %332 = phi i64 [ %349, %352 ], [ %293, %290 ]
  %333 = phi i32 [ %356, %352 ], [ %294, %290 ]
  %334 = phi i64 [ %357, %352 ], [ %295, %290 ]
  br label %335, !dbg !606

335:                                              ; preds = %335, %331
  %336 = phi i64 [ %332, %331 ], [ %338, %335 ], !dbg !607
  %337 = mul nuw nsw i64 %336, 48271, !dbg !609
  %338 = urem i64 %337, 2147483647, !dbg !611
  %339 = add nsw i64 %338, -1, !dbg !612
  %340 = icmp ult i64 %339, %80, !dbg !613
  br i1 %340, label %341, label %335, !dbg !614, !llvm.loop !615

341:                                              ; preds = %335
  %342 = shl i32 %333, %93, !dbg !605
  %343 = and i64 %339, %86, !dbg !617
  %344 = trunc i64 %343 to i32, !dbg !618
  %345 = add i32 %342, %344, !dbg !618
  br label %346, !dbg !606

346:                                              ; preds = %346, %341
  %347 = phi i64 [ %338, %341 ], [ %349, %346 ], !dbg !607
  %348 = mul nuw nsw i64 %347, 48271, !dbg !609
  %349 = urem i64 %348, 2147483647, !dbg !611
  %350 = add nsw i64 %349, -1, !dbg !612
  %351 = icmp ult i64 %350, %80, !dbg !613
  br i1 %351, label %352, label %346, !dbg !614, !llvm.loop !615

352:                                              ; preds = %346
  %353 = shl i32 %345, %93, !dbg !605
  %354 = and i64 %350, %86, !dbg !617
  %355 = trunc i64 %354 to i32, !dbg !618
  %356 = add i32 %353, %355, !dbg !618
  %357 = add nuw i64 %334, 2, !dbg !619
  %358 = icmp eq i64 %357, %71, !dbg !620
  br i1 %358, label %359, label %331, !dbg !604, !llvm.loop !650

359:                                              ; preds = %290, %352, %326
  %360 = phi i64 [ %327, %326 ], [ %292, %290 ], [ %349, %352 ]
  %361 = phi i32 [ %330, %326 ], [ %291, %290 ], [ %356, %352 ]
  %362 = icmp ult i32 %361, %8, !dbg !624
  br i1 %362, label %404, label %156, !dbg !625, !llvm.loop !621

363:                                              ; preds = %136
  br i1 %90, label %364, label %386, !dbg !627

364:                                              ; preds = %363, %381
  %365 = phi i64 [ %371, %381 ], [ %89, %363 ]
  %366 = phi i32 [ %382, %381 ], [ 0, %363 ]
  %367 = phi i64 [ %383, %381 ], [ 0, %363 ]
  br label %368, !dbg !628

368:                                              ; preds = %368, %364
  %369 = phi i64 [ %365, %364 ], [ %371, %368 ], !dbg !629
  %370 = mul i64 %369, 48271, !dbg !631
  %371 = urem i64 %370, 2147483647, !dbg !633
  %372 = add nsw i64 %371, -1, !dbg !634
  %373 = icmp ult i64 %372, %73, !dbg !635
  br i1 %373, label %374, label %368, !dbg !636, !llvm.loop !643

374:                                              ; preds = %368
  %375 = shl i32 %366, %91, !dbg !627
  %376 = and i64 %372, %84, !dbg !644
  %377 = trunc i64 %376 to i32, !dbg !645
  %378 = add i32 %375, %377, !dbg !645
  %379 = add nuw i64 %367, 1, !dbg !651
  %380 = icmp eq i64 %379, %77, !dbg !652
  br i1 %380, label %384, label %381, !dbg !601

381:                                              ; preds = %374, %384
  %382 = phi i32 [ %378, %374 ], [ 0, %384 ]
  %383 = phi i64 [ %379, %374 ], [ 0, %384 ]
  br label %364, !dbg !628, !llvm.loop !621

384:                                              ; preds = %374
  %385 = icmp ult i32 %378, %8, !dbg !624
  br i1 %385, label %404, label %381, !dbg !625

386:                                              ; preds = %363, %402
  %387 = phi i64 [ %396, %402 ], [ %89, %363 ]
  %388 = phi i64 [ %403, %402 ], [ 0, %363 ]
  br label %393, !dbg !628

389:                                              ; preds = %399
  %390 = and i64 %397, %84
  %391 = trunc i64 %390 to i32
  %392 = icmp ugt i32 %8, %391, !dbg !624
  br i1 %392, label %404, label %402, !dbg !625

393:                                              ; preds = %393, %386
  %394 = phi i64 [ %387, %386 ], [ %396, %393 ], !dbg !629
  %395 = mul i64 %394, 48271, !dbg !631
  %396 = urem i64 %395, 2147483647, !dbg !633
  %397 = add nsw i64 %396, -1, !dbg !634
  %398 = icmp ult i64 %397, %73, !dbg !635
  br i1 %398, label %399, label %393, !dbg !636, !llvm.loop !637

399:                                              ; preds = %393
  %400 = add nuw i64 %388, 1, !dbg !651
  %401 = icmp eq i64 %400, %77, !dbg !652
  br i1 %401, label %389, label %402, !dbg !601

402:                                              ; preds = %399, %389
  %403 = phi i64 [ %400, %399 ], [ 0, %389 ]
  br label %386, !dbg !628, !llvm.loop !621

404:                                              ; preds = %389, %384, %359, %132, %116
  %405 = phi i64 [ %103, %116 ], [ %124, %132 ], [ %360, %359 ], [ %371, %384 ], [ %396, %389 ]
  %406 = phi i32 [ %110, %116 ], [ %134, %132 ], [ %361, %359 ], [ %378, %384 ], [ %391, %389 ]
  store i64 %405, ptr %1, align 8, !tbaa !152
  br label %407, !dbg !653

407:                                              ; preds = %404, %94
  %408 = phi i32 [ 0, %94 ], [ %406, %404 ]
  %409 = add i32 %408, %6, !dbg !653
  br label %410

410:                                              ; preds = %28, %3, %407
  %411 = phi i32 [ %409, %407 ], [ %5, %3 ], [ %32, %28 ], !dbg !574
  ret i32 %411, !dbg !654
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.ctlz.i32(i32, i1 immarg) #6

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef double @_ZNSt3__119normal_distributionIdEclINS_23mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEEEEdRT_RKNS1_10param_typeE(ptr noundef nonnull align 8 dereferenceable(25) %0, ptr noundef nonnull align 8 dereferenceable(2504) %1, ptr noundef nonnull align 8 dereferenceable(16) %2) local_unnamed_addr #2 comdat align 2 !dbg !655 {
  %4 = getelementptr inbounds %"class.std::__1::normal_distribution", ptr %0, i64 0, i32 2, !dbg !656
  %5 = load i8, ptr %4, align 8, !dbg !656, !tbaa !218, !range !657, !noundef !10
  %6 = icmp eq i8 %5, 0, !dbg !656
  br i1 %6, label %7, label %11, !dbg !656

7:                                                ; preds = %3
  %8 = getelementptr inbounds %"class.std::__1::mersenne_twister_engine.0", ptr %1, i64 0, i32 1
  %9 = load i64, ptr %8, align 8, !dbg !658, !tbaa !206
  %10 = freeze i64 %9, !dbg !667
  br label %14, !dbg !667

11:                                               ; preds = %3
  store i8 0, ptr %4, align 8, !dbg !668, !tbaa !218
  %12 = getelementptr inbounds %"class.std::__1::normal_distribution", ptr %0, i64 0, i32 1, !dbg !669
  %13 = load double, ptr %12, align 8, !dbg !669, !tbaa !670
  br label %99, !dbg !671

14:                                               ; preds = %7, %14
  %15 = phi i64 [ %10, %7 ], [ %54, %14 ], !dbg !658
  %16 = add i64 %15, 1, !dbg !672
  %17 = urem i64 %16, 312, !dbg !673
  %18 = getelementptr inbounds [312 x i64], ptr %1, i64 0, i64 %15, !dbg !674
  %19 = load i64, ptr %18, align 8, !dbg !674, !tbaa !19
  %20 = and i64 %19, -2147483648, !dbg !675
  %21 = getelementptr inbounds [312 x i64], ptr %1, i64 0, i64 %17, !dbg !676
  %22 = load i64, ptr %21, align 8, !dbg !676, !tbaa !19
  %23 = and i64 %22, 2147483646, !dbg !677
  %24 = or disjoint i64 %23, %20, !dbg !678
  %25 = add i64 %15, 156, !dbg !679
  %26 = urem i64 %25, 312, !dbg !680
  %27 = getelementptr inbounds [312 x i64], ptr %1, i64 0, i64 %26, !dbg !681
  %28 = load i64, ptr %27, align 8, !dbg !681, !tbaa !19
  %29 = lshr exact i64 %24, 1, !dbg !682
  %30 = xor i64 %29, %28, !dbg !685
  %31 = and i64 %22, 1, !dbg !686
  %32 = icmp eq i64 %31, 0, !dbg !686
  %33 = select i1 %32, i64 0, i64 -5403634167711393303, !dbg !686
  %34 = xor i64 %30, %33, !dbg !687
  store i64 %34, ptr %18, align 8, !dbg !688, !tbaa !19
  %35 = load i64, ptr %8, align 8, !dbg !689, !tbaa !206
  %36 = getelementptr inbounds [312 x i64], ptr %1, i64 0, i64 %35, !dbg !690
  %37 = load i64, ptr %36, align 8, !dbg !690, !tbaa !19
  %38 = lshr i64 %37, 29, !dbg !691
  %39 = and i64 %38, 22906492245, !dbg !694
  %40 = xor i64 %39, %37, !dbg !695
  store i64 %17, ptr %8, align 8, !dbg !696, !tbaa !206
  %41 = shl i64 %40, 17, !dbg !697
  %42 = and i64 %41, 8202884508482404352, !dbg !700
  %43 = xor i64 %42, %40, !dbg !701
  %44 = shl i64 %43, 37, !dbg !702
  %45 = and i64 %44, -2270628950310912, !dbg !705
  %46 = xor i64 %45, %43, !dbg !706
  %47 = lshr i64 %46, 43, !dbg !707
  %48 = xor i64 %47, %46, !dbg !710
  %49 = uitofp i64 %48 to double, !dbg !711
  %50 = fmul double %49, 0x3BF0000000000000, !dbg !712
  %51 = tail call noundef double @llvm.fmuladd.f64(double %50, double 2.000000e+00, double -1.000000e+00), !dbg !713
  %52 = icmp ult i64 %17, 311, !dbg !714
  %53 = select i1 %52, i64 1, i64 -311, !dbg !714
  %54 = add nsw i64 %53, %17, !dbg !714
  %55 = load i64, ptr %21, align 8, !dbg !719, !tbaa !19
  %56 = and i64 %55, -2147483648, !dbg !720
  %57 = getelementptr inbounds [312 x i64], ptr %1, i64 0, i64 %54, !dbg !721
  %58 = load i64, ptr %57, align 8, !dbg !721, !tbaa !19
  %59 = and i64 %58, 2147483646, !dbg !722
  %60 = or disjoint i64 %59, %56, !dbg !723
  %61 = icmp ult i64 %17, 156, !dbg !724
  %62 = select i1 %61, i64 156, i64 -156, !dbg !724
  %63 = add nsw i64 %62, %17, !dbg !724
  %64 = getelementptr inbounds [312 x i64], ptr %1, i64 0, i64 %63, !dbg !725
  %65 = load i64, ptr %64, align 8, !dbg !725, !tbaa !19
  %66 = lshr exact i64 %60, 1, !dbg !726
  %67 = xor i64 %66, %65, !dbg !728
  %68 = and i64 %58, 1, !dbg !729
  %69 = icmp eq i64 %68, 0, !dbg !729
  %70 = select i1 %69, i64 0, i64 -5403634167711393303, !dbg !729
  %71 = xor i64 %67, %70, !dbg !730
  store i64 %71, ptr %21, align 8, !dbg !731, !tbaa !19
  %72 = lshr i64 %71, 29, !dbg !732
  %73 = and i64 %72, 22906492245, !dbg !734
  %74 = xor i64 %73, %71, !dbg !735
  store i64 %54, ptr %8, align 8, !dbg !736, !tbaa !206
  %75 = shl i64 %74, 17, !dbg !737
  %76 = and i64 %75, 8202884508482404352, !dbg !739
  %77 = xor i64 %76, %74, !dbg !740
  %78 = shl i64 %77, 37, !dbg !741
  %79 = and i64 %78, -2270628950310912, !dbg !743
  %80 = xor i64 %79, %77, !dbg !744
  %81 = lshr i64 %80, 43, !dbg !745
  %82 = xor i64 %81, %80, !dbg !747
  %83 = uitofp i64 %82 to double, !dbg !748
  %84 = fmul double %83, 0x3BF0000000000000, !dbg !749
  %85 = tail call noundef double @llvm.fmuladd.f64(double %84, double 2.000000e+00, double -1.000000e+00), !dbg !750
  %86 = fmul double %85, %85, !dbg !751
  %87 = tail call double @llvm.fmuladd.f64(double %51, double %51, double %86), !dbg !752
  %88 = fcmp ogt double %87, 1.000000e+00, !dbg !753
  %89 = fcmp oeq double %87, 0.000000e+00, !dbg !754
  %90 = or i1 %88, %89, !dbg !754
  br i1 %90, label %14, label %91, !dbg !755, !llvm.loop !756

91:                                               ; preds = %14
  %92 = tail call double @llvm.log.f64(double %87), !dbg !758
  %93 = fmul double %92, -2.000000e+00, !dbg !759
  %94 = fdiv double %93, %87, !dbg !760
  %95 = tail call double @llvm.sqrt.f64(double %94), !dbg !761
  %96 = fmul double %85, %95, !dbg !762
  %97 = getelementptr inbounds %"class.std::__1::normal_distribution", ptr %0, i64 0, i32 1, !dbg !763
  store double %96, ptr %97, align 8, !dbg !764, !tbaa !670
  store i8 1, ptr %4, align 8, !dbg !765, !tbaa !218
  %98 = fmul double %51, %95, !dbg !766
  br label %99

99:                                               ; preds = %91, %11
  %100 = phi double [ %13, %11 ], [ %98, %91 ], !dbg !767
  %101 = getelementptr inbounds %"class.std::__1::normal_distribution<>::param_type", ptr %2, i64 0, i32 1, !dbg !768
  %102 = load double, ptr %101, align 8, !dbg !768, !tbaa !771
  %103 = load double, ptr %2, align 8, !dbg !772, !tbaa !775
  %104 = tail call double @llvm.fmuladd.f64(double %100, double %102, double %103), !dbg !776
  ret double %104, !dbg !777
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.log.f64(double) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #6

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden noundef double @_ZNSt3__118generate_canonicalB8ne180100IdLm53ENS_26subtract_with_carry_engineImLm24ELm10ELm24EEEEET_RT1_(ptr noundef nonnull align 8 dereferenceable(208) %0) local_unnamed_addr #2 comdat !dbg !778 {
  %2 = getelementptr inbounds %"class.std::__1::subtract_with_carry_engine", ptr %0, i64 0, i32 2, !dbg !779
  %3 = load i64, ptr %2, align 8, !dbg !779, !tbaa !269
  %4 = add i64 %3, 14, !dbg !782
  %5 = urem i64 %4, 24, !dbg !783
  %6 = getelementptr inbounds [24 x i64], ptr %0, i64 0, i64 %5, !dbg !784
  %7 = getelementptr inbounds [24 x i64], ptr %0, i64 0, i64 %3, !dbg !785
  %8 = getelementptr inbounds %"class.std::__1::subtract_with_carry_engine", ptr %0, i64 0, i32 1, !dbg !786
  %9 = load i64, ptr %8, align 8, !dbg !786, !tbaa !265
  %10 = icmp eq i64 %9, 0, !dbg !787
  %11 = load i64, ptr %6, align 8, !dbg !788, !tbaa !19
  br i1 %10, label %12, label %15, !dbg !786

12:                                               ; preds = %1
  %13 = load i64, ptr %7, align 8, !dbg !789, !tbaa !19
  %14 = icmp ult i64 %11, %13, !dbg !790
  br label %20, !dbg !786

15:                                               ; preds = %1
  %16 = icmp eq i64 %11, 0, !dbg !791
  %17 = load i64, ptr %7, align 8, !dbg !792, !tbaa !19
  %18 = icmp ule i64 %11, %17
  %19 = select i1 %16, i1 true, i1 %18, !dbg !793
  br label %20, !dbg !793

20:                                               ; preds = %12, %15
  %21 = phi i64 [ %13, %12 ], [ %17, %15 ], !dbg !792
  %22 = phi i1 [ %14, %12 ], [ %19, %15 ]
  %23 = zext i1 %22 to i64
  %24 = add i64 %9, %21, !dbg !794
  %25 = sub i64 %11, %24, !dbg !794
  %26 = and i64 %25, 16777215, !dbg !795
  store i64 %26, ptr %7, align 8, !dbg !796, !tbaa !19
  store i64 %23, ptr %8, align 8, !dbg !797, !tbaa !265
  %27 = load i64, ptr %2, align 8, !dbg !798, !tbaa !269
  %28 = freeze i64 %27, !dbg !799
  %29 = add i64 %28, 1, !dbg !799
  %30 = urem i64 %29, 24, !dbg !800
  store i64 %30, ptr %2, align 8, !dbg !801, !tbaa !269
  %31 = load i64, ptr %7, align 8, !dbg !802, !tbaa !19
  %32 = icmp ult i64 %30, 10, !dbg !803
  %33 = select i1 %32, i64 14, i64 -10, !dbg !803
  %34 = add nsw i64 %30, %33, !dbg !803
  %35 = getelementptr inbounds [24 x i64], ptr %0, i64 0, i64 %34, !dbg !805
  %36 = getelementptr inbounds [24 x i64], ptr %0, i64 0, i64 %30, !dbg !806
  %37 = load i64, ptr %35, align 8, !dbg !807, !tbaa !19
  br i1 %22, label %41, label %38, !dbg !808

38:                                               ; preds = %20
  %39 = load i64, ptr %36, align 8, !dbg !809, !tbaa !19
  %40 = icmp ult i64 %37, %39, !dbg !810
  br label %46, !dbg !808

41:                                               ; preds = %20
  %42 = icmp eq i64 %37, 0, !dbg !811
  %43 = load i64, ptr %36, align 8, !dbg !812, !tbaa !19
  %44 = icmp ule i64 %37, %43
  %45 = select i1 %42, i1 true, i1 %44, !dbg !813
  br label %46, !dbg !813

46:                                               ; preds = %38, %41
  %47 = phi i64 [ %39, %38 ], [ %43, %41 ], !dbg !812
  %48 = phi i1 [ %40, %38 ], [ %45, %41 ]
  %49 = zext i1 %48 to i64
  %50 = add i64 %47, %23, !dbg !814
  %51 = sub i64 %37, %50, !dbg !814
  %52 = and i64 %51, 16777215, !dbg !815
  store i64 %52, ptr %36, align 8, !dbg !816, !tbaa !19
  store i64 %49, ptr %8, align 8, !dbg !817, !tbaa !265
  %53 = add nuw nsw i64 %30, 1, !dbg !818
  %54 = icmp eq i64 %53, 24, !dbg !819
  %55 = select i1 %54, i64 0, i64 %53, !dbg !819
  %56 = freeze i64 %55, !dbg !820
  store i64 %56, ptr %2, align 8, !dbg !821, !tbaa !269
  %57 = add i64 %56, 14, !dbg !820
  %58 = add i64 %56, -10, !dbg !803
  %59 = icmp ult i64 %57, 24, !dbg !803
  %60 = select i1 %59, i64 %57, i64 %58, !dbg !803
  %61 = getelementptr inbounds [24 x i64], ptr %0, i64 0, i64 %60, !dbg !805
  %62 = getelementptr inbounds [24 x i64], ptr %0, i64 0, i64 %56, !dbg !806
  %63 = load i64, ptr %61, align 8, !dbg !807, !tbaa !19
  br i1 %48, label %64, label %69, !dbg !808

64:                                               ; preds = %46
  %65 = icmp eq i64 %63, 0, !dbg !811
  %66 = load i64, ptr %62, align 8, !dbg !812, !tbaa !19
  %67 = icmp ule i64 %63, %66
  %68 = select i1 %65, i1 true, i1 %67, !dbg !813
  br label %72, !dbg !813

69:                                               ; preds = %46
  %70 = load i64, ptr %62, align 8, !dbg !809, !tbaa !19
  %71 = icmp ult i64 %63, %70, !dbg !810
  br label %72, !dbg !808

72:                                               ; preds = %69, %64
  %73 = phi i64 [ %70, %69 ], [ %66, %64 ], !dbg !812
  %74 = phi i1 [ %71, %69 ], [ %68, %64 ]
  %75 = uitofp i64 %52 to double, !dbg !822
  %76 = uitofp i64 %31 to double, !dbg !823
  %77 = tail call double @llvm.fmuladd.f64(double %75, double 0x4170000000000000, double %76), !dbg !824
  %78 = zext i1 %74 to i64
  %79 = add i64 %73, %49, !dbg !814
  %80 = sub i64 %63, %79, !dbg !814
  %81 = and i64 %80, 16777215, !dbg !815
  store i64 %81, ptr %62, align 8, !dbg !816, !tbaa !19
  store i64 %78, ptr %8, align 8, !dbg !817, !tbaa !265
  %82 = add i64 %56, 1, !dbg !818
  %83 = add i64 %56, -23, !dbg !819
  %84 = icmp ult i64 %82, 24, !dbg !819
  %85 = select i1 %84, i64 %82, i64 %83, !dbg !819
  store i64 %85, ptr %2, align 8, !dbg !821, !tbaa !269
  %86 = uitofp i64 %81 to double, !dbg !822
  %87 = tail call double @llvm.fmuladd.f64(double %86, double 0x42F0000000000000, double %77), !dbg !824
  %88 = fmul double %87, 0x3B70000000000000, !dbg !825
  ret double %88, !dbg !826
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i64 @_ZNSt3__124uniform_int_distributionIlEclINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEElRT_RKNS1_10param_typeE(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef nonnull align 8 dereferenceable(5000) %1, ptr noundef nonnull align 8 dereferenceable(16) %2) local_unnamed_addr #2 comdat align 2 !dbg !827 {
  %4 = alloca %"class.std::__1::__independent_bits_engine.13", align 8
  %5 = alloca %"class.std::__1::__independent_bits_engine.13", align 8
  %6 = getelementptr inbounds %"class.std::__1::uniform_int_distribution<long>::param_type", ptr %2, i64 0, i32 1, !dbg !828
  %7 = load i64, ptr %6, align 8, !dbg !828, !tbaa !349
  %8 = load i64, ptr %2, align 8, !dbg !831, !tbaa !346
  %9 = sub i64 %7, %8, !dbg !834
  %10 = add i64 %9, 1, !dbg !835
  %11 = icmp eq i64 %7, %8, !dbg !836
  br i1 %11, label %96, label %12, !dbg !837

12:                                               ; preds = %3
  %13 = icmp eq i64 %10, 0, !dbg !838
  br i1 %13, label %14, label %18, !dbg !839

14:                                               ; preds = %12
  call void @llvm.lifetime.start.p0(i64 72, ptr nonnull %4) #15, !dbg !840
  store ptr %1, ptr %4, align 8, !dbg !841, !tbaa !446
  %15 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %4, i64 0, i32 1, !dbg !844
  %16 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %4, i64 0, i32 5, !dbg !845
  store <4 x i64> <i64 64, i64 32, i64 2, i64 2>, ptr %15, align 8, !dbg !844, !tbaa !19
  store <4 x i64> <i64 4294967296, i64 0, i64 4294967295, i64 8589934591>, ptr %16, align 8, !dbg !845
  %17 = call noundef i64 @_ZNSt3__125__independent_bits_engineINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEmE6__evalENS_17integral_constantIbLb1EEE(ptr noundef nonnull align 8 dereferenceable(72) %4), !dbg !846
  call void @llvm.lifetime.end.p0(i64 72, ptr nonnull %4) #15, !dbg !849
  br label %96, !dbg !849

18:                                               ; preds = %12
  %19 = tail call i64 @llvm.ctlz.i64(i64 %10, i1 true), !dbg !850, !range !854
  %20 = lshr i64 9223372036854775807, %19, !dbg !855
  %21 = and i64 %20, %10, !dbg !856
  %22 = icmp eq i64 %21, 0, !dbg !857
  %23 = select i1 %22, i64 63, i64 64, !dbg !858
  %24 = sub nuw nsw i64 %23, %19, !dbg !859
  call void @llvm.lifetime.start.p0(i64 72, ptr nonnull %5) #15, !dbg !860
  store ptr %1, ptr %5, align 8, !dbg !861, !tbaa !446
  %25 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 1, !dbg !863
  store i64 %24, ptr %25, align 8, !dbg !863, !tbaa !864
  %26 = lshr i64 %24, 5, !dbg !866
  %27 = and i64 %24, 31, !dbg !867
  %28 = icmp ne i64 %27, 0, !dbg !868
  %29 = zext i1 %28 to i64, !dbg !869
  %30 = add nuw nsw i64 %26, %29, !dbg !870
  %31 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 3, !dbg !871
  store i64 %30, ptr %31, align 8, !dbg !872, !tbaa !873
  %32 = trunc i64 %24 to i8, !dbg !874
  %33 = trunc i64 %30 to i8, !dbg !874
  %34 = udiv i8 %32, %33, !dbg !874
  %35 = zext nneg i8 %34 to i64, !dbg !874
  %36 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 2, !dbg !875
  store i64 %35, ptr %36, align 8, !dbg !876, !tbaa !877
  %37 = icmp ult i8 %34, 64, !dbg !878
  %38 = shl nsw i64 -1, %35, !dbg !879
  %39 = and i64 %38, 4294967296, !dbg !879
  %40 = select i1 %37, i64 %39, i64 0, !dbg !879
  %41 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 5, !dbg !880
  store i64 %40, ptr %41, align 8, !dbg !880
  %42 = sub nuw nsw i64 4294967296, %40, !dbg !881
  %43 = udiv i64 %40, %30, !dbg !882
  %44 = icmp ugt i64 %42, %43, !dbg !883
  br i1 %44, label %45, label %59, !dbg !884

45:                                               ; preds = %18
  %46 = add nuw nsw i64 %30, 1, !dbg !885
  store i64 %46, ptr %31, align 8, !dbg !885, !tbaa !873
  %47 = trunc i64 %46 to i8, !dbg !886
  %48 = udiv i8 %32, %47, !dbg !886
  %49 = urem i8 %32, %47, !dbg !887
  %50 = zext nneg i8 %48 to i64, !dbg !886
  store i64 %50, ptr %36, align 8, !dbg !888, !tbaa !877
  %51 = icmp ult i8 %48, 64, !dbg !889
  br i1 %51, label %52, label %55, !dbg !890

52:                                               ; preds = %45
  %53 = shl nsw i64 -1, %50, !dbg !891
  %54 = and i64 %53, 4294967296, !dbg !891
  store i64 %54, ptr %41, align 8, !dbg !892, !tbaa !893
  br label %59, !dbg !894

55:                                               ; preds = %45
  store i64 0, ptr %41, align 8, !dbg !895, !tbaa !893
  %56 = zext nneg i8 %49 to i64, !dbg !887
  %57 = sub nsw i64 %46, %56, !dbg !896
  %58 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 4, !dbg !897
  store i64 %57, ptr %58, align 8, !dbg !898, !tbaa !899
  br label %81, !dbg !900

59:                                               ; preds = %52, %18
  %60 = phi i8 [ %47, %52 ], [ %33, %18 ], !dbg !887
  %61 = phi i64 [ %46, %52 ], [ %30, %18 ], !dbg !901
  %62 = phi i64 [ %50, %52 ], [ %35, %18 ], !dbg !900
  %63 = freeze i64 %62, !dbg !902
  %64 = urem i8 %32, %60, !dbg !887
  %65 = zext nneg i8 %64 to i64, !dbg !887
  %66 = sub nsw i64 %61, %65, !dbg !896
  %67 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 4, !dbg !897
  store i64 %66, ptr %67, align 8, !dbg !898, !tbaa !899
  %68 = icmp ult i64 %63, 63, !dbg !903
  br i1 %68, label %69, label %81, !dbg !900

69:                                               ; preds = %59
  %70 = add nuw nsw i64 %63, 1, !dbg !904
  %71 = lshr i64 2147483648, %63, !dbg !905
  %72 = shl i64 %71, %70, !dbg !906
  %73 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 6, !dbg !880
  store i64 %72, ptr %73, align 8, !dbg !880, !tbaa !907
  %74 = icmp eq i64 %63, 0, !dbg !902
  %75 = sub nuw nsw i64 64, %63, !dbg !908
  %76 = lshr i64 -1, %75, !dbg !908
  %77 = select i1 %74, i64 0, i64 %76, !dbg !908
  %78 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 7, !dbg !909
  store i64 %77, ptr %78, align 8, !dbg !910, !tbaa !911
  %79 = xor i64 %63, 63, !dbg !912
  %80 = lshr i64 -1, %79, !dbg !912
  br label %87, !dbg !912

81:                                               ; preds = %55, %59
  %82 = phi i64 [ %63, %59 ], [ 64, %55 ]
  %83 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 6, !dbg !880
  store i64 0, ptr %83, align 8, !dbg !880, !tbaa !907
  %84 = sub nuw nsw i64 64, %82, !dbg !908
  %85 = lshr i64 -1, %84, !dbg !908
  %86 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 7, !dbg !909
  store i64 %85, ptr %86, align 8, !dbg !910, !tbaa !911
  br label %87, !dbg !912

87:                                               ; preds = %81, %69
  %88 = phi i64 [ %80, %69 ], [ -1, %81 ]
  %89 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %5, i64 0, i32 8, !dbg !913
  store i64 %88, ptr %89, align 8, !dbg !914, !tbaa !915
  br label %90, !dbg !916

90:                                               ; preds = %90, %87
  %91 = call noundef i64 @_ZNSt3__125__independent_bits_engineINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEmE6__evalENS_17integral_constantIbLb1EEE(ptr noundef nonnull align 8 dereferenceable(72) %5), !dbg !917
  %92 = icmp ult i64 %91, %10, !dbg !919
  br i1 %92, label %93, label %90, !dbg !920, !llvm.loop !921

93:                                               ; preds = %90
  %94 = load i64, ptr %2, align 8, !dbg !923, !tbaa !346
  %95 = add i64 %94, %91, !dbg !925
  call void @llvm.lifetime.end.p0(i64 72, ptr nonnull %5) #15, !dbg !926
  br label %96

96:                                               ; preds = %3, %14, %93
  %97 = phi i64 [ %17, %14 ], [ %95, %93 ], [ %7, %3 ], !dbg !859
  ret i64 %97, !dbg !926
}

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden noundef i64 @_ZNSt3__125__independent_bits_engineINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEmE6__evalENS_17integral_constantIbLb1EEE(ptr noundef nonnull align 8 dereferenceable(72) %0) local_unnamed_addr #2 comdat align 2 !dbg !927 {
  %2 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %0, i64 0, i32 4
  %3 = load i64, ptr %2, align 8, !dbg !928, !tbaa !899
  %4 = icmp eq i64 %3, 0, !dbg !929
  br i1 %4, label %16, label %5, !dbg !930

5:                                                ; preds = %1
  %6 = load ptr, ptr %0, align 8, !tbaa !931
  %7 = getelementptr inbounds %"class.std::__1::mersenne_twister_engine", ptr %6, i64 0, i32 1
  %8 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %0, i64 0, i32 5
  %9 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %0, i64 0, i32 2
  %10 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %0, i64 0, i32 7
  %11 = load i64, ptr %7, align 8, !dbg !932, !tbaa !41
  br label %12, !dbg !930

12:                                               ; preds = %5, %66
  %13 = phi i64 [ %11, %5 ], [ %32, %66 ], !dbg !932
  %14 = phi i64 [ 0, %5 ], [ %73, %66 ]
  %15 = phi i64 [ 0, %5 ], [ %74, %66 ]
  br label %29, !dbg !934

16:                                               ; preds = %66, %1
  %17 = phi i64 [ 0, %1 ], [ %73, %66 ], !dbg !935
  %18 = phi i64 [ 0, %1 ], [ %75, %66 ], !dbg !928
  %19 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %0, i64 0, i32 3
  %20 = load i64, ptr %19, align 8, !dbg !936, !tbaa !873
  %21 = icmp ult i64 %18, %20, !dbg !937
  br i1 %21, label %22, label %81, !dbg !938

22:                                               ; preds = %16
  %23 = load ptr, ptr %0, align 8, !tbaa !931
  %24 = getelementptr inbounds %"class.std::__1::mersenne_twister_engine", ptr %23, i64 0, i32 1
  %25 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %0, i64 0, i32 6
  %26 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %0, i64 0, i32 2
  %27 = getelementptr inbounds %"class.std::__1::__independent_bits_engine.13", ptr %0, i64 0, i32 8
  %28 = load i64, ptr %24, align 8, !dbg !939, !tbaa !41
  br label %77, !dbg !938

29:                                               ; preds = %12, %29
  %30 = phi i64 [ %13, %12 ], [ %32, %29 ], !dbg !932
  %31 = add i64 %30, 1, !dbg !941
  %32 = urem i64 %31, 624, !dbg !942
  %33 = getelementptr inbounds [624 x i64], ptr %6, i64 0, i64 %30, !dbg !943
  %34 = load i64, ptr %33, align 8, !dbg !943, !tbaa !19
  %35 = and i64 %34, -2147483648, !dbg !944
  %36 = getelementptr inbounds [624 x i64], ptr %6, i64 0, i64 %32, !dbg !945
  %37 = load i64, ptr %36, align 8, !dbg !945, !tbaa !19
  %38 = and i64 %37, 2147483646, !dbg !946
  %39 = or disjoint i64 %38, %35, !dbg !947
  %40 = add i64 %30, 397, !dbg !948
  %41 = urem i64 %40, 624, !dbg !949
  %42 = getelementptr inbounds [624 x i64], ptr %6, i64 0, i64 %41, !dbg !950
  %43 = load i64, ptr %42, align 8, !dbg !950, !tbaa !19
  %44 = lshr exact i64 %39, 1, !dbg !951
  %45 = xor i64 %44, %43, !dbg !953
  %46 = and i64 %37, 1, !dbg !954
  %47 = icmp eq i64 %46, 0, !dbg !954
  %48 = select i1 %47, i64 0, i64 2567483615, !dbg !954
  %49 = xor i64 %45, %48, !dbg !955
  store i64 %49, ptr %33, align 8, !dbg !956, !tbaa !19
  %50 = load i64, ptr %7, align 8, !dbg !957, !tbaa !41
  %51 = getelementptr inbounds [624 x i64], ptr %6, i64 0, i64 %50, !dbg !958
  %52 = load i64, ptr %51, align 8, !dbg !958, !tbaa !19
  %53 = lshr i64 %52, 11, !dbg !959
  %54 = and i64 %53, 4294967295, !dbg !961
  %55 = xor i64 %54, %52, !dbg !962
  store i64 %32, ptr %7, align 8, !dbg !963, !tbaa !41
  %56 = shl i64 %55, 7, !dbg !964
  %57 = and i64 %56, 2636928640, !dbg !966
  %58 = xor i64 %57, %55, !dbg !967
  %59 = shl i64 %58, 15, !dbg !968
  %60 = and i64 %59, 4022730752, !dbg !970
  %61 = xor i64 %60, %58, !dbg !971
  %62 = lshr i64 %61, 18, !dbg !972
  %63 = xor i64 %62, %61, !dbg !974
  %64 = load i64, ptr %8, align 8, !dbg !975, !tbaa !893
  %65 = icmp ult i64 %63, %64, !dbg !976
  br i1 %65, label %66, label %29, !dbg !977, !llvm.loop !978

66:                                               ; preds = %29
  %67 = load i64, ptr %9, align 8, !dbg !980, !tbaa !877
  %68 = icmp ult i64 %67, 64, !dbg !981
  %69 = shl i64 %14, %67, !dbg !980
  %70 = select i1 %68, i64 %69, i64 0, !dbg !980
  %71 = load i64, ptr %10, align 8, !dbg !982, !tbaa !911
  %72 = and i64 %71, %63, !dbg !983
  %73 = add i64 %70, %72, !dbg !984
  %74 = add nuw i64 %15, 1, !dbg !985
  %75 = load i64, ptr %2, align 8, !dbg !928, !tbaa !899
  %76 = icmp ult i64 %74, %75, !dbg !929
  br i1 %76, label %12, label %16, !dbg !930, !llvm.loop !986

77:                                               ; preds = %22, %120
  %78 = phi i64 [ %28, %22 ], [ %86, %120 ], !dbg !939
  %79 = phi i64 [ %17, %22 ], [ %128, %120 ]
  %80 = phi i64 [ %18, %22 ], [ %129, %120 ]
  br label %83, !dbg !988

81:                                               ; preds = %120, %16
  %82 = phi i64 [ %17, %16 ], [ %128, %120 ], !dbg !935
  ret i64 %82, !dbg !989

83:                                               ; preds = %77, %83
  %84 = phi i64 [ %78, %77 ], [ %86, %83 ], !dbg !939
  %85 = add i64 %84, 1, !dbg !990
  %86 = urem i64 %85, 624, !dbg !991
  %87 = getelementptr inbounds [624 x i64], ptr %23, i64 0, i64 %84, !dbg !992
  %88 = load i64, ptr %87, align 8, !dbg !992, !tbaa !19
  %89 = and i64 %88, -2147483648, !dbg !993
  %90 = getelementptr inbounds [624 x i64], ptr %23, i64 0, i64 %86, !dbg !994
  %91 = load i64, ptr %90, align 8, !dbg !994, !tbaa !19
  %92 = and i64 %91, 2147483646, !dbg !995
  %93 = or disjoint i64 %92, %89, !dbg !996
  %94 = add i64 %84, 397, !dbg !997
  %95 = urem i64 %94, 624, !dbg !998
  %96 = getelementptr inbounds [624 x i64], ptr %23, i64 0, i64 %95, !dbg !999
  %97 = load i64, ptr %96, align 8, !dbg !999, !tbaa !19
  %98 = lshr exact i64 %93, 1, !dbg !1000
  %99 = xor i64 %98, %97, !dbg !1002
  %100 = and i64 %91, 1, !dbg !1003
  %101 = icmp eq i64 %100, 0, !dbg !1003
  %102 = select i1 %101, i64 0, i64 2567483615, !dbg !1003
  %103 = xor i64 %99, %102, !dbg !1004
  store i64 %103, ptr %87, align 8, !dbg !1005, !tbaa !19
  %104 = load i64, ptr %24, align 8, !dbg !1006, !tbaa !41
  %105 = getelementptr inbounds [624 x i64], ptr %23, i64 0, i64 %104, !dbg !1007
  %106 = load i64, ptr %105, align 8, !dbg !1007, !tbaa !19
  %107 = lshr i64 %106, 11, !dbg !1008
  %108 = and i64 %107, 4294967295, !dbg !1010
  %109 = xor i64 %108, %106, !dbg !1011
  store i64 %86, ptr %24, align 8, !dbg !1012, !tbaa !41
  %110 = shl i64 %109, 7, !dbg !1013
  %111 = and i64 %110, 2636928640, !dbg !1015
  %112 = xor i64 %111, %109, !dbg !1016
  %113 = shl i64 %112, 15, !dbg !1017
  %114 = and i64 %113, 4022730752, !dbg !1019
  %115 = xor i64 %114, %112, !dbg !1020
  %116 = lshr i64 %115, 18, !dbg !1021
  %117 = xor i64 %116, %115, !dbg !1023
  %118 = load i64, ptr %25, align 8, !dbg !1024, !tbaa !907
  %119 = icmp ult i64 %117, %118, !dbg !1025
  br i1 %119, label %120, label %83, !dbg !1026, !llvm.loop !1027

120:                                              ; preds = %83
  %121 = load i64, ptr %26, align 8, !dbg !1029, !tbaa !877
  %122 = icmp ult i64 %121, 63, !dbg !1030
  %123 = add nuw nsw i64 %121, 1, !dbg !1029
  %124 = shl i64 %79, %123, !dbg !1029
  %125 = select i1 %122, i64 %124, i64 0, !dbg !1029
  %126 = load i64, ptr %27, align 8, !dbg !1031, !tbaa !915
  %127 = and i64 %126, %117, !dbg !1032
  %128 = add i64 %125, %127, !dbg !1033
  %129 = add nuw i64 %80, 1, !dbg !1034
  %130 = load i64, ptr %19, align 8, !dbg !936, !tbaa !873
  %131 = icmp ult i64 %129, %130, !dbg !937
  br i1 %131, label %77, label %81, !dbg !938, !llvm.loop !1035
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctlz.i64(i64, i1 immarg) #6

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt3__121discrete_distributionIiE10param_type6__initEv(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #2 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !1037 {
  %2 = alloca %"class.std::__1::vector.2", align 8
  %3 = load ptr, ptr %0, align 8, !dbg !1038, !tbaa !446
  %4 = getelementptr inbounds %"class.std::__1::vector.2", ptr %0, i64 0, i32 1, !dbg !1041
  %5 = load ptr, ptr %4, align 8, !dbg !1041, !tbaa !446
  %6 = icmp eq ptr %3, %5, !dbg !1042
  br i1 %6, label %99, label %7, !dbg !1043

7:                                                ; preds = %1
  %8 = ptrtoint ptr %5 to i64, !dbg !1044
  %9 = ptrtoint ptr %3 to i64, !dbg !1044
  %10 = sub i64 %8, %9, !dbg !1044
  %11 = ashr exact i64 %10, 3, !dbg !1044
  %12 = icmp ugt i64 %11, 1, !dbg !1047
  br i1 %12, label %13, label %98, !dbg !1048

13:                                               ; preds = %7, %13
  %14 = phi double [ %17, %13 ], [ 0.000000e+00, %7 ]
  %15 = phi ptr [ %18, %13 ], [ %3, %7 ]
  %16 = load double, ptr %15, align 8, !dbg !1049, !tbaa !215
  %17 = fadd double %14, %16, !dbg !1053
  %18 = getelementptr inbounds double, ptr %15, i64 1, !dbg !1054
  %19 = icmp eq ptr %18, %5, !dbg !1057
  br i1 %19, label %20, label %13, !dbg !1062, !llvm.loop !1063

20:                                               ; preds = %13
  %21 = icmp ult ptr %3, %5, !dbg !1065
  br i1 %21, label %22, label %48, !dbg !1068

22:                                               ; preds = %20
  %23 = add i64 %9, 8, !dbg !1068
  %24 = tail call i64 @llvm.umax.i64(i64 %8, i64 %23), !dbg !1068
  %25 = xor i64 %9, -1, !dbg !1068
  %26 = add i64 %24, %25, !dbg !1068
  %27 = lshr i64 %26, 3, !dbg !1068
  %28 = add nuw nsw i64 %27, 1, !dbg !1068
  %29 = icmp ult i64 %26, 24, !dbg !1068
  br i1 %29, label %46, label %30, !dbg !1068

30:                                               ; preds = %22
  %31 = and i64 %28, 4611686018427387900, !dbg !1068
  %32 = shl i64 %31, 3, !dbg !1068
  %33 = getelementptr i8, ptr %3, i64 %32, !dbg !1068
  %34 = insertelement <4 x double> poison, double %17, i64 0, !dbg !1068
  %35 = shufflevector <4 x double> %34, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !1068
  br label %36, !dbg !1068

36:                                               ; preds = %36, %30
  %37 = phi i64 [ 0, %30 ], [ %42, %36 ]
  %38 = shl i64 %37, 3, !dbg !1068
  %39 = getelementptr i8, ptr %3, i64 %38, !dbg !1068
  %40 = load <4 x double>, ptr %39, align 8, !dbg !1069, !tbaa !215
  %41 = fdiv <4 x double> %40, %35, !dbg !1069
  store <4 x double> %41, ptr %39, align 8, !dbg !1069, !tbaa !215
  %42 = add nuw i64 %37, 4
  %43 = icmp eq i64 %42, %31
  br i1 %43, label %44, label %36, !llvm.loop !1070

44:                                               ; preds = %36
  %45 = icmp eq i64 %28, %31, !dbg !1068
  br i1 %45, label %48, label %46, !dbg !1068

46:                                               ; preds = %22, %44
  %47 = phi ptr [ %3, %22 ], [ %33, %44 ]
  br label %92, !dbg !1068

48:                                               ; preds = %92, %44, %20
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #15, !dbg !1074
  %49 = add nsw i64 %11, -1, !dbg !1075
  %50 = getelementptr inbounds %"class.std::__1::vector.2", ptr %2, i64 0, i32 1, !dbg !1076
  %51 = icmp eq i64 %49, 0, !dbg !1079
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %2, i8 0, i64 24, i1 false), !dbg !1076
  br i1 %51, label %68, label %52, !dbg !1080

52:                                               ; preds = %48
  %53 = icmp ugt i64 %49, 2305843009213693951, !dbg !1081
  br i1 %53, label %54, label %56, !dbg !1083

54:                                               ; preds = %52
  invoke void @_ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %2) #19
          to label %55 unwind label %62, !dbg !1084

55:                                               ; preds = %54
  unreachable, !dbg !1084

56:                                               ; preds = %52
  %57 = shl nuw i64 %49, 3, !dbg !1085
  %58 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %57) #16
          to label %59 unwind label %62, !dbg !1088

59:                                               ; preds = %56
  %60 = getelementptr inbounds double, ptr %58, i64 %49, !dbg !1091
  tail call void @llvm.memset.p0.i64(ptr nonnull align 8 %58, i8 0, i64 %57, i1 false), !dbg !1092, !tbaa !215
  %61 = getelementptr i8, ptr %58, i64 %57, !dbg !1099
  br label %68, !dbg !1100

62:                                               ; preds = %56, %54
  %63 = landingpad { ptr, i32 }
          cleanup, !dbg !1101
  %64 = load ptr, ptr %2, align 8, !dbg !1102, !tbaa !440
  %65 = icmp eq ptr %64, null, !dbg !1107
  br i1 %65, label %67, label %66, !dbg !1108

66:                                               ; preds = %62
  store ptr %64, ptr %50, align 8, !dbg !1109, !tbaa !475
  call void @_ZdlPv(ptr noundef nonnull %64) #17, !dbg !1112
  br label %67, !dbg !1118

67:                                               ; preds = %66, %62
  resume { ptr, i32 } %63, !dbg !1101

68:                                               ; preds = %48, %59
  %69 = phi ptr [ null, %48 ], [ %60, %59 ]
  %70 = phi ptr [ null, %48 ], [ %61, %59 ]
  %71 = phi ptr [ null, %48 ], [ %58, %59 ], !dbg !1119
  %72 = getelementptr inbounds double, ptr %5, i64 -1, !dbg !1122
  %73 = icmp eq ptr %3, %72, !dbg !1129
  br i1 %73, label %87, label %74, !dbg !1135

74:                                               ; preds = %68
  %75 = load double, ptr %3, align 8, !dbg !1136, !tbaa !215
  store double %75, ptr %71, align 8, !dbg !1137, !tbaa !215
  %76 = getelementptr inbounds double, ptr %3, i64 1, !dbg !1138
  %77 = icmp eq ptr %76, %72, !dbg !1140
  br i1 %77, label %87, label %78, !dbg !1143

78:                                               ; preds = %74, %78
  %79 = phi ptr [ %85, %78 ], [ %76, %74 ]
  %80 = phi ptr [ %82, %78 ], [ %71, %74 ]
  %81 = phi double [ %84, %78 ], [ %75, %74 ]
  %82 = getelementptr inbounds double, ptr %80, i64 1, !dbg !1138
  %83 = load double, ptr %79, align 8, !dbg !1144, !tbaa !215
  %84 = fadd double %81, %83, !dbg !1145
  store double %84, ptr %82, align 8, !dbg !1146, !tbaa !215
  %85 = getelementptr inbounds double, ptr %79, i64 1, !dbg !1138
  %86 = icmp eq ptr %85, %72, !dbg !1140
  br i1 %86, label %87, label %78, !dbg !1143, !llvm.loop !1147

87:                                               ; preds = %78, %68, %74
  store ptr %71, ptr %0, align 8, !dbg !1149, !tbaa !446
  store ptr %70, ptr %4, align 8, !dbg !1156, !tbaa !446
  %88 = getelementptr inbounds %"class.std::__1::vector.2", ptr %0, i64 0, i32 2, !dbg !1158
  store ptr %69, ptr %88, align 8, !dbg !1161, !tbaa !446
  %89 = icmp eq ptr %3, null, !dbg !1163
  br i1 %89, label %91, label %90, !dbg !1166

90:                                               ; preds = %87
  tail call void @_ZdlPv(ptr noundef nonnull %3) #17, !dbg !1167
  br label %91, !dbg !1173

91:                                               ; preds = %87, %90
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #15, !dbg !1174
  br label %99, !dbg !1174

92:                                               ; preds = %46, %92
  %93 = phi ptr [ %96, %92 ], [ %47, %46 ]
  %94 = load double, ptr %93, align 8, !dbg !1069, !tbaa !215
  %95 = fdiv double %94, %17, !dbg !1069
  store double %95, ptr %93, align 8, !dbg !1069, !tbaa !215
  %96 = getelementptr inbounds double, ptr %93, i64 1, !dbg !1175
  %97 = icmp ult ptr %96, %5, !dbg !1065
  br i1 %97, label %92, label %48, !dbg !1068, !llvm.loop !1177

98:                                               ; preds = %7
  store ptr %3, ptr %4, align 8, !dbg !1178, !tbaa !475
  tail call void @_ZNSt3__16vectorIdNS_9allocatorIdEEE13shrink_to_fitEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #15, !dbg !1183
  br label %99

99:                                               ; preds = %91, %98, %1
  ret void, !dbg !1184
}

; Function Attrs: mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ne180100Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #7 comdat align 2 !dbg !1185 {
  tail call void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef nonnull @.str) #19, !dbg !1186
  unreachable, !dbg !1186
}

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZNSt3__120__throw_length_errorB8ne180100EPKc(ptr noundef %0) local_unnamed_addr #8 comdat personality ptr @__gxx_personality_v0 !dbg !1187 {
  %2 = tail call ptr @__cxa_allocate_exception(i64 16) #15, !dbg !1189
  invoke void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef %0)
          to label %3 unwind label %4, !dbg !1190

3:                                                ; preds = %1
  tail call void @__cxa_throw(ptr nonnull %2, ptr nonnull @_ZTISt12length_error, ptr nonnull @_ZNSt12length_errorD1Ev) #19, !dbg !1189
  unreachable, !dbg !1189

4:                                                ; preds = %1
  %5 = landingpad { ptr, i32 }
          cleanup, !dbg !1191
  tail call void @__cxa_free_exception(ptr %2) #15, !dbg !1189
  resume { ptr, i32 } %5, !dbg !1189
}

declare ptr @__cxa_allocate_exception(i64) local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr hidden void @_ZNSt12length_errorC2B8ne180100EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1) unnamed_addr #2 comdat align 2 !dbg !1192 {
  tail call void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef %1), !dbg !1193
  store ptr getelementptr inbounds ({ [5 x ptr] }, ptr @_ZTVSt12length_error, i64 0, inrange i32 0, i64 2), ptr %0, align 8, !dbg !1194, !tbaa !1195
  ret void, !dbg !1197
}

declare void @__cxa_free_exception(ptr) local_unnamed_addr

; Function Attrs: nounwind
declare void @_ZNSt12length_errorD1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #9

declare void @__cxa_throw(ptr, ptr, ptr) local_unnamed_addr

declare void @_ZNSt11logic_errorC2EPKc(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #10

; Function Attrs: inlinehint mustprogress noreturn uwtable
define linkonce_odr hidden void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() local_unnamed_addr #8 comdat !dbg !1198 {
  %1 = tail call ptr @__cxa_allocate_exception(i64 8) #15, !dbg !1199
  tail call void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8) %1) #15, !dbg !1200
  tail call void @__cxa_throw(ptr nonnull %1, ptr nonnull @_ZTISt20bad_array_new_length, ptr nonnull @_ZNSt20bad_array_new_lengthD1Ev) #19, !dbg !1199
  unreachable, !dbg !1199
}

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthC1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #9

; Function Attrs: nounwind
declare void @_ZNSt20bad_array_new_lengthD1Ev(ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #9

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #11

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr hidden void @_ZNSt3__16vectorIdNS_9allocatorIdEEE13shrink_to_fitEv(ptr noundef nonnull align 8 dereferenceable(24) %0) local_unnamed_addr #12 comdat align 2 personality ptr @__gxx_personality_v0 !dbg !1201 {
  %2 = getelementptr inbounds %"class.std::__1::vector.2", ptr %0, i64 0, i32 2, !dbg !1202
  %3 = load ptr, ptr %2, align 8, !dbg !1207, !tbaa !446
  %4 = load ptr, ptr %0, align 8, !dbg !1208, !tbaa !446
  %5 = ptrtoint ptr %3 to i64, !dbg !1209
  %6 = ptrtoint ptr %4 to i64, !dbg !1209
  %7 = sub i64 %5, %6, !dbg !1209
  %8 = getelementptr inbounds %"class.std::__1::vector.2", ptr %0, i64 0, i32 1, !dbg !1210
  %9 = load ptr, ptr %8, align 8, !dbg !1210, !tbaa !446
  %10 = ptrtoint ptr %9 to i64, !dbg !1212
  %11 = sub i64 %10, %6, !dbg !1212
  %12 = icmp ugt i64 %7, %11, !dbg !1213
  br i1 %12, label %13, label %72, !dbg !1214

13:                                               ; preds = %1
  %14 = icmp eq ptr %9, %4, !dbg !1215
  br i1 %14, label %54, label %15, !dbg !1219

15:                                               ; preds = %13
  %16 = icmp slt i64 %11, 0, !dbg !1220
  br i1 %16, label %17, label %19, !dbg !1223

17:                                               ; preds = %15
  invoke void @_ZSt28__throw_bad_array_new_lengthB8ne180100v() #19
          to label %18 unwind label %68, !dbg !1224

18:                                               ; preds = %17
  unreachable, !dbg !1224

19:                                               ; preds = %15
  %20 = invoke noalias noundef nonnull ptr @_Znwm(i64 noundef %11) #16
          to label %21 unwind label %68, !dbg !1225

21:                                               ; preds = %19
  %22 = getelementptr inbounds i8, ptr %20, i64 %11, !dbg !1228
  %23 = add i64 %10, -8, !dbg !1229
  %24 = sub i64 %23, %6, !dbg !1229
  %25 = lshr i64 %24, 3, !dbg !1229
  %26 = add nuw nsw i64 %25, 1, !dbg !1229
  %27 = icmp ult i64 %24, 56, !dbg !1229
  %28 = ptrtoint ptr %20 to i64
  %29 = sub i64 %6, %28, !dbg !1229
  %30 = icmp ult i64 %29, 128, !dbg !1229
  %31 = or i1 %27, %30, !dbg !1229
  br i1 %31, label %51, label %32, !dbg !1229

32:                                               ; preds = %21
  %33 = and i64 %26, 4611686018427387900, !dbg !1229
  %34 = mul i64 %33, -8, !dbg !1229
  %35 = getelementptr i8, ptr %22, i64 %34, !dbg !1229
  %36 = mul i64 %33, -8, !dbg !1229
  %37 = getelementptr i8, ptr %9, i64 %36, !dbg !1229
  %38 = getelementptr double, ptr %9, i64 -4, !dbg !1229
  %39 = getelementptr double, ptr %22, i64 -4, !dbg !1229
  br label %40, !dbg !1229

40:                                               ; preds = %40, %32
  %41 = phi i64 [ 0, %32 ], [ %47, %40 ]
  %42 = mul i64 %41, -8, !dbg !1229
  %43 = mul i64 %41, -8, !dbg !1229
  %44 = getelementptr i8, ptr %38, i64 %43, !dbg !1245
  %45 = load <4 x double>, ptr %44, align 8, !dbg !1245, !tbaa !215, !noalias !1246
  %46 = getelementptr i8, ptr %39, i64 %42, !dbg !1255
  store <4 x double> %45, ptr %46, align 8, !dbg !1255, !tbaa !215, !noalias !1246
  %47 = add nuw i64 %41, 4
  %48 = icmp eq i64 %47, %33
  br i1 %48, label %49, label %40, !llvm.loop !1256

49:                                               ; preds = %40
  %50 = icmp eq i64 %26, %33, !dbg !1229
  br i1 %50, label %63, label %51, !dbg !1229

51:                                               ; preds = %21, %49
  %52 = phi ptr [ %22, %21 ], [ %35, %49 ]
  %53 = phi ptr [ %9, %21 ], [ %37, %49 ]
  br label %56, !dbg !1229

54:                                               ; preds = %13
  %55 = getelementptr inbounds i8, ptr null, i64 %11, !dbg !1228
  br label %63, !dbg !1258

56:                                               ; preds = %51, %56
  %57 = phi ptr [ %61, %56 ], [ %52, %51 ], !dbg !1267
  %58 = phi ptr [ %59, %56 ], [ %53, %51 ]
  %59 = getelementptr inbounds double, ptr %58, i64 -1, !dbg !1267
  %60 = load double, ptr %59, align 8, !dbg !1245, !tbaa !215, !noalias !1246
  %61 = getelementptr inbounds double, ptr %57, i64 -1, !dbg !1273
  store double %60, ptr %61, align 8, !dbg !1255, !tbaa !215, !noalias !1246
  %62 = icmp eq ptr %59, %4, !dbg !1275
  br i1 %62, label %63, label %56, !dbg !1229, !llvm.loop !1278

63:                                               ; preds = %56, %49, %54
  %64 = phi ptr [ %55, %54 ], [ %22, %49 ], [ %22, %56 ]
  %65 = phi ptr [ %55, %54 ], [ %35, %49 ], [ %61, %56 ], !dbg !1279
  store ptr %65, ptr %0, align 8, !dbg !1279, !tbaa !446
  store ptr %64, ptr %8, align 8, !dbg !1281, !tbaa !446
  store ptr %64, ptr %2, align 8, !dbg !1283, !tbaa !446
  %66 = icmp eq ptr %4, null, !dbg !1285
  br i1 %66, label %72, label %67, !dbg !1285

67:                                               ; preds = %63
  tail call void @_ZdlPv(ptr noundef nonnull %4) #17, !dbg !1286
  br label %72, !dbg !1292

68:                                               ; preds = %19, %17
  %69 = landingpad { ptr, i32 }
          catch ptr null, !dbg !1293
  %70 = extractvalue { ptr, i32 } %69, 0, !dbg !1293
  %71 = tail call ptr @__cxa_begin_catch(ptr %70) #15, !dbg !1294
  invoke void @__cxa_end_catch()
          to label %72 unwind label %73, !dbg !1295

72:                                               ; preds = %67, %63, %68, %1
  ret void, !dbg !1293

73:                                               ; preds = %68
  %74 = landingpad { ptr, i32 }
          catch ptr null, !dbg !1295
  %75 = extractvalue { ptr, i32 } %74, 0, !dbg !1295
  tail call void @__clang_call_terminate(ptr %75) #18, !dbg !1295
  unreachable, !dbg !1295
}

declare void @__cxa_end_catch() local_unnamed_addr

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i32 @_ZNSt3__121discrete_distributionIiEclINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEEEiRT_RKNS1_10param_typeE(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 8 dereferenceable(5000) %1, ptr noundef nonnull align 8 dereferenceable(24) %2) local_unnamed_addr #2 comdat align 2 !dbg !1296 {
  %4 = load ptr, ptr %2, align 8, !dbg !1297, !tbaa !440
  %5 = getelementptr inbounds %"class.std::__1::vector.2", ptr %2, i64 0, i32 1, !dbg !1300
  %6 = load ptr, ptr %5, align 8, !dbg !1300, !tbaa !475
  %7 = getelementptr inbounds %"class.std::__1::mersenne_twister_engine", ptr %1, i64 0, i32 1, !dbg !1303
  %8 = load i64, ptr %7, align 8, !dbg !1303, !tbaa !41
  %9 = freeze i64 %8, !dbg !1308
  %10 = add i64 %9, 1, !dbg !1308
  %11 = urem i64 %10, 624, !dbg !1309
  %12 = getelementptr inbounds [624 x i64], ptr %1, i64 0, i64 %9, !dbg !1310
  %13 = load i64, ptr %12, align 8, !dbg !1310, !tbaa !19
  %14 = and i64 %13, -2147483648, !dbg !1311
  %15 = getelementptr inbounds [624 x i64], ptr %1, i64 0, i64 %11, !dbg !1312
  %16 = load i64, ptr %15, align 8, !dbg !1312, !tbaa !19
  %17 = and i64 %16, 2147483646, !dbg !1313
  %18 = or disjoint i64 %17, %14, !dbg !1314
  %19 = add i64 %9, 397, !dbg !1315
  %20 = urem i64 %19, 624, !dbg !1316
  %21 = getelementptr inbounds [624 x i64], ptr %1, i64 0, i64 %20, !dbg !1317
  %22 = load i64, ptr %21, align 8, !dbg !1317, !tbaa !19
  %23 = lshr exact i64 %18, 1, !dbg !1318
  %24 = xor i64 %23, %22, !dbg !1320
  %25 = and i64 %16, 1, !dbg !1321
  %26 = icmp eq i64 %25, 0, !dbg !1321
  %27 = select i1 %26, i64 0, i64 2567483615, !dbg !1321
  %28 = xor i64 %24, %27, !dbg !1322
  store i64 %28, ptr %12, align 8, !dbg !1323, !tbaa !19
  %29 = load i64, ptr %7, align 8, !dbg !1324, !tbaa !41
  %30 = getelementptr inbounds [624 x i64], ptr %1, i64 0, i64 %29, !dbg !1325
  %31 = load i64, ptr %30, align 8, !dbg !1325, !tbaa !19
  %32 = lshr i64 %31, 11, !dbg !1326
  %33 = and i64 %32, 4294967295, !dbg !1328
  %34 = xor i64 %33, %31, !dbg !1329
  store i64 %11, ptr %7, align 8, !dbg !1330, !tbaa !41
  %35 = shl i64 %34, 7, !dbg !1331
  %36 = and i64 %35, 2636928640, !dbg !1333
  %37 = xor i64 %36, %34, !dbg !1334
  %38 = shl i64 %37, 15, !dbg !1335
  %39 = and i64 %38, 4022730752, !dbg !1337
  %40 = xor i64 %39, %37, !dbg !1338
  %41 = lshr i64 %40, 18, !dbg !1339
  %42 = xor i64 %41, %40, !dbg !1341
  %43 = uitofp i64 %42 to double, !dbg !1342
  %44 = add nuw nsw i64 %11, 1, !dbg !1343
  %45 = icmp eq i64 %44, 624, !dbg !1345
  %46 = select i1 %45, i64 0, i64 %44, !dbg !1345
  %47 = load i64, ptr %15, align 8, !dbg !1346, !tbaa !19
  %48 = and i64 %47, -2147483648, !dbg !1347
  %49 = getelementptr inbounds [624 x i64], ptr %1, i64 0, i64 %46, !dbg !1348
  %50 = load i64, ptr %49, align 8, !dbg !1348, !tbaa !19
  %51 = and i64 %50, 2147483646, !dbg !1349
  %52 = or disjoint i64 %51, %48, !dbg !1350
  %53 = icmp ult i64 %11, 227, !dbg !1351
  %54 = select i1 %53, i64 397, i64 -227, !dbg !1351
  %55 = add nsw i64 %54, %11, !dbg !1351
  %56 = getelementptr inbounds [624 x i64], ptr %1, i64 0, i64 %55, !dbg !1352
  %57 = load i64, ptr %56, align 8, !dbg !1352, !tbaa !19
  %58 = lshr exact i64 %52, 1, !dbg !1353
  %59 = xor i64 %58, %57, !dbg !1355
  %60 = and i64 %50, 1, !dbg !1356
  %61 = icmp eq i64 %60, 0, !dbg !1356
  %62 = select i1 %61, i64 0, i64 2567483615, !dbg !1356
  %63 = xor i64 %59, %62, !dbg !1357
  store i64 %63, ptr %15, align 8, !dbg !1358, !tbaa !19
  %64 = lshr i64 %63, 11, !dbg !1359
  %65 = and i64 %64, 4294967295, !dbg !1361
  %66 = xor i64 %65, %63, !dbg !1362
  store i64 %46, ptr %7, align 8, !dbg !1363, !tbaa !41
  %67 = shl i64 %66, 7, !dbg !1364
  %68 = and i64 %67, 2636928640, !dbg !1366
  %69 = xor i64 %68, %66, !dbg !1367
  %70 = shl i64 %69, 15, !dbg !1368
  %71 = and i64 %70, 4022730752, !dbg !1370
  %72 = xor i64 %71, %69, !dbg !1371
  %73 = lshr i64 %72, 18, !dbg !1372
  %74 = xor i64 %73, %72, !dbg !1374
  %75 = uitofp i64 %74 to double, !dbg !1375
  %76 = tail call double @llvm.fmuladd.f64(double %75, double 0x41F0000000000000, double %43), !dbg !1376
  %77 = fmul double %76, 0x3BF0000000000000, !dbg !1377
  %78 = fadd double %77, 0.000000e+00, !dbg !1378
  %79 = icmp eq ptr %6, %4, !dbg !1379
  %80 = ptrtoint ptr %4 to i64, !dbg !1387
  br i1 %79, label %100, label %81, !dbg !1388

81:                                               ; preds = %3
  %82 = ptrtoint ptr %6 to i64, !dbg !1389
  %83 = sub i64 %82, %80, !dbg !1389
  %84 = ashr exact i64 %83, 3, !dbg !1389
  br label %85, !dbg !1388

85:                                               ; preds = %85, %81
  %86 = phi i64 [ %84, %81 ], [ %96, %85 ]
  %87 = phi ptr [ %4, %81 ], [ %95, %85 ]
  %88 = lshr i64 %86, 1, !dbg !1399
  %89 = getelementptr inbounds double, ptr %87, i64 %88, !dbg !1403
  %90 = load double, ptr %89, align 8, !dbg !1416, !tbaa !215
  %91 = fcmp olt double %78, %90, !dbg !1423
  %92 = getelementptr inbounds double, ptr %89, i64 1, !dbg !1424
  %93 = xor i64 %88, -1, !dbg !1424
  %94 = add i64 %86, %93, !dbg !1424
  %95 = select i1 %91, ptr %87, ptr %92, !dbg !1424
  %96 = select i1 %91, i64 %88, i64 %94, !dbg !1424
  %97 = icmp eq i64 %96, 0, !dbg !1379
  br i1 %97, label %98, label %85, !dbg !1388, !llvm.loop !1425

98:                                               ; preds = %85
  %99 = ptrtoint ptr %95 to i64, !dbg !1427
  br label %100, !dbg !1427

100:                                              ; preds = %3, %98
  %101 = phi i64 [ %99, %98 ], [ %80, %3 ], !dbg !1427
  %102 = sub i64 %101, %80, !dbg !1427
  %103 = lshr exact i64 %102, 3, !dbg !1427
  %104 = trunc i64 %103 to i32, !dbg !1429
  ret i32 %104, !dbg !1430
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #13

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umax.i64(i64, i64) #13

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { noinline noreturn nounwind uwtable "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { inlinehint mustprogress noreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #9 = { nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #10 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #11 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #12 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #13 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #15 = { nounwind }
attributes #16 = { builtin allocsize(0) }
attributes #17 = { builtin nounwind }
attributes #18 = { noreturn nounwind }
attributes #19 = { noreturn }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "s19_random_distributions.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "rnd_uniform_mean", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 7, column: 3, scope: !8)
!12 = !DILocation(line: 7, column: 20, scope: !8)
!13 = !DILocation(line: 651, column: 11, scope: !14, inlinedAt: !16)
!14 = distinct !DISubprogram(name: "seed", scope: !15, file: !15, line: 649, type: !9, scopeLine: 650, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!15 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__random/mersenne_twister_engine.h", directory: "")
!16 = distinct !DILocation(line: 188, column: 78, scope: !17, inlinedAt: !18)
!17 = distinct !DISubprogram(name: "mersenne_twister_engine", scope: !15, file: !15, line: 188, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!18 = distinct !DILocation(line: 7, column: 16, scope: !8)
!19 = !{!20, !20, i64 0}
!20 = !{!"long", !21, i64 0}
!21 = !{!"omnipotent char", !22, i64 0}
!22 = !{!"Simple C++ TBAA"}
!23 = !DILocation(line: 652, column: 3, scope: !14, inlinedAt: !16)
!24 = !DILocation(line: 653, column: 25, scope: !14, inlinedAt: !16)
!25 = !DILocation(line: 303, column: 16, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "__rshift<30UL, 0>", scope: !15, file: !15, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!27 = distinct !DILocation(line: 653, column: 41, scope: !14, inlinedAt: !16)
!28 = !DILocation(line: 653, column: 39, scope: !14, inlinedAt: !16)
!29 = !DILocation(line: 653, column: 22, scope: !14, inlinedAt: !16)
!30 = !DILocation(line: 653, column: 75, scope: !14, inlinedAt: !16)
!31 = !DILocation(line: 653, column: 82, scope: !14, inlinedAt: !16)
!32 = !DILocation(line: 653, column: 5, scope: !14, inlinedAt: !16)
!33 = !DILocation(line: 653, column: 15, scope: !14, inlinedAt: !16)
!34 = !DILocation(line: 652, column: 35, scope: !14, inlinedAt: !16)
!35 = !DILocation(line: 652, column: 28, scope: !14, inlinedAt: !16)
!36 = distinct !{!36, !23, !37, !38}
!37 = !DILocation(line: 653, column: 84, scope: !14, inlinedAt: !16)
!38 = !{!"llvm.loop.mustprogress"}
!39 = !DILocation(line: 654, column: 3, scope: !14, inlinedAt: !16)
!40 = !DILocation(line: 654, column: 8, scope: !14, inlinedAt: !16)
!41 = !{!42, !20, i64 4992}
!42 = !{!"_ZTSNSt3__123mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEE", !21, i64 0, !20, i64 4992}
!43 = !DILocation(line: 10, column: 21, scope: !8)
!44 = !DILocation(line: 10, column: 3, scope: !8)
!45 = !DILocation(line: 0, scope: !8)
!46 = !DILocation(line: 11, column: 10, scope: !8)
!47 = !DILocation(line: 12, column: 1, scope: !8)
!48 = !DILocation(line: 11, column: 3, scope: !8)
!49 = !DILocation(line: 737, column: 31, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "operator()", scope: !15, file: !15, line: 736, type: !9, scopeLine: 736, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!51 = distinct !DILocation(line: 41, column: 26, scope: !52, inlinedAt: !54)
!52 = distinct !DISubprogram(name: "generate_canonical<double, 53UL, std::__1::mersenne_twister_engine<unsigned long, 32UL, 624UL, 397UL, 31UL, 2567483615UL, 11UL, 4294967295UL, 7UL, 2636928640UL, 15UL, 4022730752UL, 18UL, 1812433253UL> >", scope: !53, file: !53, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__random/generate_canonical.h", directory: "")
!54 = distinct !DILocation(line: 103, column: 32, scope: !55, inlinedAt: !57)
!55 = distinct !DISubprogram(name: "operator()<std::__1::mersenne_twister_engine<unsigned long, 32UL, 624UL, 397UL, 31UL, 2567483615UL, 11UL, 4294967295UL, 7UL, 2636928640UL, 15UL, 4022730752UL, 18UL, 1812433253UL> >", scope: !56, file: !56, line: 101, type: !9, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!56 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__random/uniform_real_distribution.h", directory: "")
!57 = distinct !DILocation(line: 73, column: 12, scope: !58, inlinedAt: !59)
!58 = distinct !DISubprogram(name: "operator()<std::__1::mersenne_twister_engine<unsigned long, 32UL, 624UL, 397UL, 31UL, 2567483615UL, 11UL, 4294967295UL, 7UL, 2636928640UL, 15UL, 4022730752UL, 18UL, 1812433253UL> >", scope: !56, file: !56, line: 72, type: !9, scopeLine: 72, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!59 = distinct !DILocation(line: 10, column: 36, scope: !8)
!60 = !DILocation(line: 737, column: 36, scope: !50, inlinedAt: !51)
!61 = !DILocation(line: 737, column: 41, scope: !50, inlinedAt: !51)
!62 = !DILocation(line: 739, column: 31, scope: !50, inlinedAt: !51)
!63 = !DILocation(line: 739, column: 42, scope: !50, inlinedAt: !51)
!64 = !DILocation(line: 739, column: 56, scope: !50, inlinedAt: !51)
!65 = !DILocation(line: 739, column: 66, scope: !50, inlinedAt: !51)
!66 = !DILocation(line: 739, column: 53, scope: !50, inlinedAt: !51)
!67 = !DILocation(line: 740, column: 36, scope: !50, inlinedAt: !51)
!68 = !DILocation(line: 740, column: 43, scope: !50, inlinedAt: !51)
!69 = !DILocation(line: 741, column: 30, scope: !50, inlinedAt: !51)
!70 = !DILocation(line: 303, column: 16, scope: !71, inlinedAt: !72)
!71 = distinct !DISubprogram(name: "__rshift<1UL, 0>", scope: !15, file: !15, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = distinct !DILocation(line: 741, column: 42, scope: !50, inlinedAt: !51)
!73 = !DILocation(line: 741, column: 40, scope: !50, inlinedAt: !51)
!74 = !DILocation(line: 741, column: 67, scope: !50, inlinedAt: !51)
!75 = !DILocation(line: 741, column: 60, scope: !50, inlinedAt: !51)
!76 = !DILocation(line: 741, column: 28, scope: !50, inlinedAt: !51)
!77 = !DILocation(line: 742, column: 35, scope: !50, inlinedAt: !51)
!78 = !DILocation(line: 742, column: 30, scope: !50, inlinedAt: !51)
!79 = !DILocation(line: 303, column: 16, scope: !80, inlinedAt: !81)
!80 = distinct !DISubprogram(name: "__rshift<11UL, 0>", scope: !15, file: !15, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!81 = distinct !DILocation(line: 742, column: 44, scope: !50, inlinedAt: !51)
!82 = !DILocation(line: 742, column: 70, scope: !50, inlinedAt: !51)
!83 = !DILocation(line: 742, column: 41, scope: !50, inlinedAt: !51)
!84 = !DILocation(line: 743, column: 28, scope: !50, inlinedAt: !51)
!85 = !DILocation(line: 293, column: 17, scope: !86, inlinedAt: !87)
!86 = distinct !DISubprogram(name: "__lshift<7UL, 0>", scope: !15, file: !15, line: 292, type: !9, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = distinct !DILocation(line: 744, column: 10, scope: !50, inlinedAt: !51)
!88 = !DILocation(line: 744, column: 29, scope: !50, inlinedAt: !51)
!89 = !DILocation(line: 744, column: 7, scope: !50, inlinedAt: !51)
!90 = !DILocation(line: 293, column: 17, scope: !91, inlinedAt: !92)
!91 = distinct !DISubprogram(name: "__lshift<15UL, 0>", scope: !15, file: !15, line: 292, type: !9, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!92 = distinct !DILocation(line: 745, column: 10, scope: !50, inlinedAt: !51)
!93 = !DILocation(line: 745, column: 29, scope: !50, inlinedAt: !51)
!94 = !DILocation(line: 745, column: 7, scope: !50, inlinedAt: !51)
!95 = !DILocation(line: 303, column: 16, scope: !96, inlinedAt: !97)
!96 = distinct !DISubprogram(name: "__rshift<18UL, 0>", scope: !15, file: !15, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = distinct !DILocation(line: 746, column: 16, scope: !50, inlinedAt: !51)
!98 = !DILocation(line: 746, column: 14, scope: !50, inlinedAt: !51)
!99 = !DILocation(line: 41, column: 26, scope: !52, inlinedAt: !54)
!100 = !DILocation(line: 737, column: 36, scope: !50, inlinedAt: !101)
!101 = distinct !DILocation(line: 43, column: 14, scope: !52, inlinedAt: !54)
!102 = !DILocation(line: 737, column: 41, scope: !50, inlinedAt: !101)
!103 = !DILocation(line: 739, column: 31, scope: !50, inlinedAt: !101)
!104 = !DILocation(line: 739, column: 42, scope: !50, inlinedAt: !101)
!105 = !DILocation(line: 739, column: 56, scope: !50, inlinedAt: !101)
!106 = !DILocation(line: 739, column: 66, scope: !50, inlinedAt: !101)
!107 = !DILocation(line: 739, column: 53, scope: !50, inlinedAt: !101)
!108 = !DILocation(line: 740, column: 43, scope: !50, inlinedAt: !101)
!109 = !DILocation(line: 741, column: 30, scope: !50, inlinedAt: !101)
!110 = !DILocation(line: 303, column: 16, scope: !71, inlinedAt: !111)
!111 = distinct !DILocation(line: 741, column: 42, scope: !50, inlinedAt: !101)
!112 = !DILocation(line: 741, column: 40, scope: !50, inlinedAt: !101)
!113 = !DILocation(line: 741, column: 67, scope: !50, inlinedAt: !101)
!114 = !DILocation(line: 741, column: 60, scope: !50, inlinedAt: !101)
!115 = !DILocation(line: 741, column: 28, scope: !50, inlinedAt: !101)
!116 = !DILocation(line: 303, column: 16, scope: !80, inlinedAt: !117)
!117 = distinct !DILocation(line: 742, column: 44, scope: !50, inlinedAt: !101)
!118 = !DILocation(line: 742, column: 70, scope: !50, inlinedAt: !101)
!119 = !DILocation(line: 742, column: 41, scope: !50, inlinedAt: !101)
!120 = !DILocation(line: 743, column: 28, scope: !50, inlinedAt: !101)
!121 = !DILocation(line: 293, column: 17, scope: !86, inlinedAt: !122)
!122 = distinct !DILocation(line: 744, column: 10, scope: !50, inlinedAt: !101)
!123 = !DILocation(line: 744, column: 29, scope: !50, inlinedAt: !101)
!124 = !DILocation(line: 744, column: 7, scope: !50, inlinedAt: !101)
!125 = !DILocation(line: 293, column: 17, scope: !91, inlinedAt: !126)
!126 = distinct !DILocation(line: 745, column: 10, scope: !50, inlinedAt: !101)
!127 = !DILocation(line: 745, column: 29, scope: !50, inlinedAt: !101)
!128 = !DILocation(line: 745, column: 7, scope: !50, inlinedAt: !101)
!129 = !DILocation(line: 303, column: 16, scope: !96, inlinedAt: !130)
!130 = distinct !DILocation(line: 746, column: 16, scope: !50, inlinedAt: !101)
!131 = !DILocation(line: 746, column: 14, scope: !50, inlinedAt: !101)
!132 = !DILocation(line: 43, column: 13, scope: !52, inlinedAt: !54)
!133 = !DILocation(line: 43, column: 10, scope: !52, inlinedAt: !54)
!134 = !DILocation(line: 44, column: 15, scope: !52, inlinedAt: !54)
!135 = !DILocation(line: 103, column: 107, scope: !55, inlinedAt: !57)
!136 = !DILocation(line: 10, column: 33, scope: !8)
!137 = !DILocation(line: 10, column: 26, scope: !8)
!138 = distinct !{!138, !44, !139, !38}
!139 = !DILocation(line: 10, column: 44, scope: !8)
!140 = distinct !DISubprogram(name: "rnd_dice_histogram", scope: !1, file: !1, line: 14, type: !9, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!141 = !DILocation(line: 15, column: 3, scope: !140)
!142 = !DILocation(line: 243, column: 88, scope: !143, inlinedAt: !145)
!143 = distinct !DISubprogram(name: "seed", scope: !144, file: !144, line: 243, type: !9, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!144 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__random/linear_congruential_engine.h", directory: "")
!145 = distinct !DILocation(line: 212, column: 5, scope: !146, inlinedAt: !147)
!146 = distinct !DISubprogram(name: "seed", scope: !144, file: !144, line: 211, type: !9, scopeLine: 211, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!147 = distinct !DILocation(line: 203, column: 80, scope: !148, inlinedAt: !149)
!148 = distinct !DISubprogram(name: "linear_congruential_engine", scope: !144, file: !144, line: 203, type: !9, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!149 = distinct !DILocation(line: 15, column: 20, scope: !140)
!150 = !DILocation(line: 243, column: 84, scope: !143, inlinedAt: !145)
!151 = !DILocation(line: 243, column: 82, scope: !143, inlinedAt: !145)
!152 = !{!153, !20, i64 0}
!153 = !{!"_ZTSNSt3__126linear_congruential_engineImLm48271ELm0ELm2147483647EEE", !20, i64 0}
!154 = !DILocation(line: 16, column: 3, scope: !140)
!155 = !DILocation(line: 152, column: 11, scope: !156, inlinedAt: !158)
!156 = distinct !DISubprogram(name: "param_type", scope: !157, file: !157, line: 151, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!157 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__random/uniform_int_distribution.h", directory: "")
!158 = distinct !DILocation(line: 172, column: 14, scope: !159, inlinedAt: !160)
!159 = distinct !DISubprogram(name: "uniform_int_distribution", scope: !157, file: !157, line: 170, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!160 = distinct !DILocation(line: 16, column: 38, scope: !140)
!161 = !{!162, !163, i64 0}
!162 = !{!"_ZTSNSt3__124uniform_int_distributionIiE10param_typeE", !163, i64 0, !163, i64 4}
!163 = !{!"int", !21, i64 0}
!164 = !DILocation(line: 152, column: 22, scope: !156, inlinedAt: !158)
!165 = !{!162, !163, i64 4}
!166 = !DILocation(line: 18, column: 8, scope: !140)
!167 = !DILocation(line: 18, column: 21, scope: !140)
!168 = !DILocation(line: 18, column: 3, scope: !140)
!169 = !DILocation(line: 0, scope: !140)
!170 = !DILocation(line: 23, column: 1, scope: !140)
!171 = !DILocation(line: 22, column: 3, scope: !140)
!172 = !DILocation(line: 183, column: 12, scope: !173, inlinedAt: !174)
!173 = distinct !DISubprogram(name: "operator()<std::__1::linear_congruential_engine<unsigned long, 48271UL, 0UL, 2147483647UL> >", scope: !157, file: !157, line: 182, type: !9, scopeLine: 182, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!174 = distinct !DILocation(line: 19, column: 21, scope: !140)
!175 = !DILocation(line: 19, column: 15, scope: !140)
!176 = !DILocation(line: 19, column: 13, scope: !140)
!177 = !{!163, !163, i64 0}
!178 = !DILocation(line: 20, column: 11, scope: !140)
!179 = !DILocation(line: 20, column: 9, scope: !140)
!180 = !DILocation(line: 18, column: 26, scope: !140)
!181 = distinct !{!181, !168, !182, !38}
!182 = !DILocation(line: 21, column: 3, scope: !140)
!183 = distinct !DISubprogram(name: "rnd_normal_sample", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!184 = !DILocation(line: 26, column: 3, scope: !183)
!185 = !DILocation(line: 651, column: 11, scope: !186, inlinedAt: !187)
!186 = distinct !DISubprogram(name: "seed", scope: !15, file: !15, line: 649, type: !9, scopeLine: 650, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!187 = distinct !DILocation(line: 188, column: 78, scope: !188, inlinedAt: !189)
!188 = distinct !DISubprogram(name: "mersenne_twister_engine", scope: !15, file: !15, line: 188, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!189 = distinct !DILocation(line: 26, column: 19, scope: !183)
!190 = !DILocation(line: 652, column: 3, scope: !186, inlinedAt: !187)
!191 = !DILocation(line: 653, column: 25, scope: !186, inlinedAt: !187)
!192 = !DILocation(line: 303, column: 16, scope: !193, inlinedAt: !194)
!193 = distinct !DISubprogram(name: "__rshift<62UL, 0>", scope: !15, file: !15, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!194 = distinct !DILocation(line: 653, column: 41, scope: !186, inlinedAt: !187)
!195 = !DILocation(line: 653, column: 39, scope: !186, inlinedAt: !187)
!196 = !DILocation(line: 653, column: 22, scope: !186, inlinedAt: !187)
!197 = !DILocation(line: 653, column: 75, scope: !186, inlinedAt: !187)
!198 = !DILocation(line: 653, column: 5, scope: !186, inlinedAt: !187)
!199 = !DILocation(line: 653, column: 15, scope: !186, inlinedAt: !187)
!200 = !DILocation(line: 652, column: 35, scope: !186, inlinedAt: !187)
!201 = !DILocation(line: 652, column: 28, scope: !186, inlinedAt: !187)
!202 = distinct !{!202, !190, !203, !38}
!203 = !DILocation(line: 653, column: 84, scope: !186, inlinedAt: !187)
!204 = !DILocation(line: 654, column: 3, scope: !186, inlinedAt: !187)
!205 = !DILocation(line: 654, column: 8, scope: !186, inlinedAt: !187)
!206 = !{!207, !20, i64 2496}
!207 = !{!"_ZTSNSt3__123mersenne_twister_engineImLm64ELm312ELm156ELm31ELm13043109905998158313ELm29ELm6148914691236517205ELm17ELm8202884508482404352ELm37ELm18444473444759240704ELm43ELm6364136223846793005EEE", !21, i64 0, !20, i64 2496}
!208 = !DILocation(line: 27, column: 3, scope: !183)
!209 = !DILocation(line: 45, column: 11, scope: !210, inlinedAt: !212)
!210 = distinct !DISubprogram(name: "param_type", scope: !211, file: !211, line: 44, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!211 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__random/normal_distribution.h", directory: "")
!212 = distinct !DILocation(line: 66, column: 14, scope: !213, inlinedAt: !214)
!213 = distinct !DISubprogram(name: "normal_distribution", scope: !211, file: !211, line: 65, type: !9, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!214 = distinct !DILocation(line: 27, column: 36, scope: !183)
!215 = !{!216, !216, i64 0}
!216 = !{!"double", !21, i64 0}
!217 = !DILocation(line: 66, column: 45, scope: !213, inlinedAt: !214)
!218 = !{!219, !221, i64 24}
!219 = !{!"_ZTSNSt3__119normal_distributionIdEE", !220, i64 0, !216, i64 16, !221, i64 24}
!220 = !{!"_ZTSNSt3__119normal_distributionIdE10param_typeE", !216, i64 0, !216, i64 8}
!221 = !{!"bool", !21, i64 0}
!222 = !DILocation(line: 29, column: 21, scope: !183)
!223 = !DILocation(line: 29, column: 3, scope: !183)
!224 = !DILocation(line: 0, scope: !183)
!225 = !DILocation(line: 31, column: 1, scope: !183)
!226 = !DILocation(line: 30, column: 3, scope: !183)
!227 = !DILocation(line: 77, column: 12, scope: !228, inlinedAt: !229)
!228 = distinct !DISubprogram(name: "operator()<std::__1::mersenne_twister_engine<unsigned long, 64UL, 312UL, 156UL, 31UL, 13043109905998158313UL, 29UL, 6148914691236517205UL, 17UL, 8202884508482404352UL, 37UL, 18444473444759240704UL, 43UL, 6364136223846793005UL> >", scope: !211, file: !211, line: 76, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!229 = distinct !DILocation(line: 29, column: 36, scope: !183)
!230 = !DILocation(line: 29, column: 33, scope: !183)
!231 = !DILocation(line: 29, column: 26, scope: !183)
!232 = distinct !{!232, !223, !233, !38}
!233 = !DILocation(line: 29, column: 42, scope: !183)
!234 = distinct !DISubprogram(name: "rnd_bernoulli_count", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!235 = !DILocation(line: 34, column: 3, scope: !234)
!236 = !DILocation(line: 147, column: 77, scope: !237, inlinedAt: !239)
!237 = distinct !DISubprogram(name: "seed", scope: !238, file: !238, line: 146, type: !9, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!238 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__random/subtract_with_carry_engine.h", directory: "")
!239 = distinct !DILocation(line: 93, column: 5, scope: !240, inlinedAt: !241)
!240 = distinct !DISubprogram(name: "seed", scope: !238, file: !238, line: 92, type: !9, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!241 = distinct !DILocation(line: 84, column: 81, scope: !242, inlinedAt: !243)
!242 = distinct !DISubprogram(name: "subtract_with_carry_engine", scope: !238, file: !238, line: 84, type: !9, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!243 = distinct !DILocation(line: 34, column: 22, scope: !234)
!244 = !DILocation(line: 243, column: 88, scope: !245, inlinedAt: !246)
!245 = distinct !DISubprogram(name: "seed", scope: !144, file: !144, line: 243, type: !9, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!246 = distinct !DILocation(line: 212, column: 5, scope: !247, inlinedAt: !248)
!247 = distinct !DISubprogram(name: "seed", scope: !144, file: !144, line: 211, type: !9, scopeLine: 211, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!248 = distinct !DILocation(line: 203, column: 80, scope: !249, inlinedAt: !250)
!249 = distinct !DISubprogram(name: "linear_congruential_engine", scope: !144, file: !144, line: 203, type: !9, scopeLine: 203, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!250 = distinct !DILocation(line: 147, column: 68, scope: !237, inlinedAt: !239)
!251 = !DILocation(line: 243, column: 84, scope: !245, inlinedAt: !246)
!252 = !DILocation(line: 85, column: 80, scope: !253, inlinedAt: !254)
!253 = distinct !DISubprogram(name: "next", scope: !144, file: !144, line: 85, type: !9, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!254 = distinct !DILocation(line: 224, column: 44, scope: !255, inlinedAt: !256)
!255 = distinct !DISubprogram(name: "operator()", scope: !144, file: !144, line: 223, type: !9, scopeLine: 223, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!256 = distinct !DILocation(line: 149, column: 42, scope: !237, inlinedAt: !239)
!257 = !DILocation(line: 85, column: 93, scope: !253, inlinedAt: !254)
!258 = !DILocation(line: 149, column: 48, scope: !237, inlinedAt: !239)
!259 = !DILocation(line: 149, column: 15, scope: !237, inlinedAt: !239)
!260 = !DILocation(line: 149, column: 5, scope: !237, inlinedAt: !239)
!261 = !DILocation(line: 150, column: 24, scope: !237, inlinedAt: !239)
!262 = !DILocation(line: 150, column: 10, scope: !237, inlinedAt: !239)
!263 = !DILocation(line: 150, column: 3, scope: !237, inlinedAt: !239)
!264 = !DILocation(line: 150, column: 8, scope: !237, inlinedAt: !239)
!265 = !{!266, !20, i64 192}
!266 = !{!"_ZTSNSt3__126subtract_with_carry_engineImLm24ELm10ELm24EEE", !21, i64 0, !20, i64 192, !20, i64 200}
!267 = !DILocation(line: 151, column: 3, scope: !237, inlinedAt: !239)
!268 = !DILocation(line: 151, column: 8, scope: !237, inlinedAt: !239)
!269 = !{!266, !20, i64 200}
!270 = !DILocation(line: 37, column: 21, scope: !234)
!271 = !DILocation(line: 37, column: 3, scope: !234)
!272 = !DILocation(line: 0, scope: !234)
!273 = !DILocation(line: 39, column: 1, scope: !234)
!274 = !DILocation(line: 38, column: 3, scope: !234)
!275 = !DILocation(line: 103, column: 32, scope: !276, inlinedAt: !277)
!276 = distinct !DISubprogram(name: "operator()<std::__1::subtract_with_carry_engine<unsigned long, 24UL, 10UL, 24UL> >", scope: !56, file: !56, line: 101, type: !9, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!277 = distinct !DILocation(line: 73, column: 12, scope: !278, inlinedAt: !279)
!278 = distinct !DISubprogram(name: "operator()<std::__1::subtract_with_carry_engine<unsigned long, 24UL, 10UL, 24UL> >", scope: !56, file: !56, line: 72, type: !9, scopeLine: 72, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!279 = distinct !DILocation(line: 90, column: 10, scope: !280, inlinedAt: !282)
!280 = distinct !DISubprogram(name: "operator()<std::__1::subtract_with_carry_engine<unsigned long, 24UL, 10UL, 24UL> >", scope: !281, file: !281, line: 87, type: !9, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!281 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__random/bernoulli_distribution.h", directory: "")
!282 = distinct !DILocation(line: 64, column: 12, scope: !283, inlinedAt: !284)
!283 = distinct !DISubprogram(name: "operator()<std::__1::subtract_with_carry_engine<unsigned long, 24UL, 10UL, 24UL> >", scope: !281, file: !281, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!284 = distinct !DILocation(line: 37, column: 36, scope: !234)
!285 = !DILocation(line: 103, column: 107, scope: !276, inlinedAt: !277)
!286 = !DILocation(line: 90, column: 21, scope: !280, inlinedAt: !282)
!287 = !DILocation(line: 37, column: 36, scope: !234)
!288 = !DILocation(line: 37, column: 33, scope: !234)
!289 = !DILocation(line: 37, column: 26, scope: !234)
!290 = distinct !{!290, !271, !291, !38}
!291 = !DILocation(line: 37, column: 41, scope: !234)
!292 = distinct !DISubprogram(name: "rnd_shuffle", scope: !1, file: !1, line: 41, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!293 = !DILocation(line: 42, column: 3, scope: !292)
!294 = !DILocation(line: 42, column: 20, scope: !292)
!295 = !DILocation(line: 651, column: 11, scope: !14, inlinedAt: !296)
!296 = distinct !DILocation(line: 188, column: 78, scope: !17, inlinedAt: !297)
!297 = distinct !DILocation(line: 42, column: 16, scope: !292)
!298 = !DILocation(line: 652, column: 3, scope: !14, inlinedAt: !296)
!299 = !DILocation(line: 653, column: 25, scope: !14, inlinedAt: !296)
!300 = !DILocation(line: 303, column: 16, scope: !26, inlinedAt: !301)
!301 = distinct !DILocation(line: 653, column: 41, scope: !14, inlinedAt: !296)
!302 = !DILocation(line: 653, column: 39, scope: !14, inlinedAt: !296)
!303 = !DILocation(line: 653, column: 22, scope: !14, inlinedAt: !296)
!304 = !DILocation(line: 653, column: 75, scope: !14, inlinedAt: !296)
!305 = !DILocation(line: 653, column: 82, scope: !14, inlinedAt: !296)
!306 = !DILocation(line: 653, column: 5, scope: !14, inlinedAt: !296)
!307 = !DILocation(line: 653, column: 15, scope: !14, inlinedAt: !296)
!308 = !DILocation(line: 652, column: 35, scope: !14, inlinedAt: !296)
!309 = !DILocation(line: 652, column: 28, scope: !14, inlinedAt: !296)
!310 = distinct !{!310, !298, !311, !38}
!311 = !DILocation(line: 653, column: 84, scope: !14, inlinedAt: !296)
!312 = !DILocation(line: 654, column: 3, scope: !14, inlinedAt: !296)
!313 = !DILocation(line: 654, column: 8, scope: !14, inlinedAt: !296)
!314 = !DILocation(line: 1369, column: 28, scope: !315, inlinedAt: !317)
!315 = distinct !DISubprogram(name: "begin", scope: !316, file: !316, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!316 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/vector", directory: "")
!317 = distinct !DILocation(line: 43, column: 18, scope: !292)
!318 = !{!319, !320, i64 0}
!319 = !{!"_ZTSNSt3__16vectorIiNS_9allocatorIiEEEE", !320, i64 0, !320, i64 8, !321, i64 16}
!320 = !{!"any pointer", !21, i64 0}
!321 = !{!"_ZTSNSt3__117__compressed_pairIPiNS_9allocatorIiEEEE", !322, i64 0}
!322 = !{!"_ZTSNSt3__122__compressed_pair_elemIPiLi0ELb0EEE", !320, i64 0}
!323 = !DILocation(line: 1381, column: 28, scope: !324, inlinedAt: !325)
!324 = distinct !DISubprogram(name: "end", scope: !316, file: !316, line: 1380, type: !9, scopeLine: 1380, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!325 = distinct !DILocation(line: 43, column: 29, scope: !292)
!326 = !{!319, !320, i64 8}
!327 = !DILocation(line: 189, column: 21, scope: !328, inlinedAt: !330)
!328 = distinct !DISubprogram(name: "operator-<int *, int *>", scope: !329, file: !329, line: 182, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!329 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/wrap_iter.h", directory: "")
!330 = distinct !DILocation(line: 143, column: 33, scope: !331, inlinedAt: !333)
!331 = distinct !DISubprogram(name: "__shuffle<std::__1::_ClassicAlgPolicy, std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *>, std::__1::mersenne_twister_engine<unsigned long, 32UL, 624UL, 397UL, 31UL, 2567483615UL, 11UL, 4294967295UL, 7UL, 2636928640UL, 15UL, 4022730752UL, 18UL, 1812433253UL> &>", scope: !332, file: !332, line: 136, type: !9, scopeLine: 136, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!332 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/shuffle.h", directory: "")
!333 = distinct !DILocation(line: 159, column: 9, scope: !334, inlinedAt: !335)
!334 = distinct !DISubprogram(name: "shuffle<std::__1::__wrap_iter<int *>, std::__1::mersenne_twister_engine<unsigned long, 32UL, 624UL, 397UL, 31UL, 2567483615UL, 11UL, 4294967295UL, 7UL, 2636928640UL, 15UL, 4022730752UL, 18UL, 1812433253UL> &>", scope: !332, file: !332, line: 158, type: !9, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!335 = distinct !DILocation(line: 43, column: 3, scope: !292)
!336 = !DILocation(line: 144, column: 11, scope: !331, inlinedAt: !333)
!337 = !DILocation(line: 144, column: 7, scope: !331, inlinedAt: !333)
!338 = !DILocation(line: 145, column: 5, scope: !331, inlinedAt: !333)
!339 = !DILocation(line: 152, column: 11, scope: !340, inlinedAt: !341)
!340 = distinct !DISubprogram(name: "param_type", scope: !157, file: !157, line: 151, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!341 = distinct !DILocation(line: 172, column: 14, scope: !342, inlinedAt: !343)
!342 = distinct !DISubprogram(name: "uniform_int_distribution", scope: !157, file: !157, line: 170, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!343 = distinct !DILocation(line: 169, column: 54, scope: !344, inlinedAt: !345)
!344 = distinct !DISubprogram(name: "uniform_int_distribution", scope: !157, file: !157, line: 169, type: !9, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!345 = distinct !DILocation(line: 145, column: 9, scope: !331, inlinedAt: !333)
!346 = !{!347, !20, i64 0}
!347 = !{!"_ZTSNSt3__124uniform_int_distributionIlE10param_typeE", !20, i64 0, !20, i64 8}
!348 = !DILocation(line: 152, column: 22, scope: !340, inlinedAt: !341)
!349 = !{!347, !20, i64 8}
!350 = !DILocation(line: 63, column: 5, scope: !351, inlinedAt: !352)
!351 = distinct !DISubprogram(name: "operator--", scope: !329, file: !329, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!352 = distinct !DILocation(line: 146, column: 10, scope: !331, inlinedAt: !333)
!353 = !DILocation(line: 121, column: 21, scope: !354, inlinedAt: !355)
!354 = distinct !DISubprogram(name: "operator<<int *>", scope: !329, file: !329, line: 120, type: !9, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!355 = distinct !DILocation(line: 146, column: 41, scope: !331, inlinedAt: !333)
!356 = !DILocation(line: 146, column: 5, scope: !331, inlinedAt: !333)
!357 = !DILocation(line: 146, scope: !331, inlinedAt: !333)
!358 = !DILocation(line: 147, column: 40, scope: !331, inlinedAt: !333)
!359 = !DILocation(line: 152, column: 11, scope: !340, inlinedAt: !360)
!360 = distinct !DILocation(line: 147, column: 40, scope: !331, inlinedAt: !333)
!361 = !DILocation(line: 152, column: 22, scope: !340, inlinedAt: !360)
!362 = !DILocation(line: 147, column: 29, scope: !331, inlinedAt: !333)
!363 = !DILocation(line: 148, column: 15, scope: !331, inlinedAt: !333)
!364 = !DILocation(line: 148, column: 11, scope: !331, inlinedAt: !333)
!365 = !DILocation(line: 77, column: 10, scope: !366, inlinedAt: !367)
!366 = distinct !DISubprogram(name: "operator+=", scope: !329, file: !329, line: 76, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!367 = distinct !DILocation(line: 73, column: 9, scope: !368, inlinedAt: !369)
!368 = distinct !DISubprogram(name: "operator+", scope: !329, file: !329, line: 71, type: !9, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!369 = distinct !DILocation(line: 149, column: 58, scope: !331, inlinedAt: !333)
!370 = !DILocation(line: 42, column: 11, scope: !371, inlinedAt: !373)
!371 = distinct !DISubprogram(name: "swap<int>", scope: !372, file: !372, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!372 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/swap.h", directory: "")
!373 = distinct !DILocation(line: 26, column: 3, scope: !374, inlinedAt: !376)
!374 = distinct !DISubprogram(name: "iter_swap<std::__1::__wrap_iter<int *>, std::__1::__wrap_iter<int *> >", scope: !375, file: !375, line: 23, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!375 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/iter_swap.h", directory: "")
!376 = distinct !DILocation(line: 137, column: 5, scope: !377, inlinedAt: !379)
!377 = distinct !DISubprogram(name: "iter_swap<std::__1::__wrap_iter<int *> &, std::__1::__wrap_iter<int *> >", scope: !378, file: !378, line: 136, type: !9, scopeLine: 136, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!378 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/iterator_operations.h", directory: "")
!379 = distinct !DILocation(line: 149, column: 9, scope: !331, inlinedAt: !333)
!380 = !DILocation(line: 43, column: 9, scope: !371, inlinedAt: !373)
!381 = !DILocation(line: 43, column: 7, scope: !371, inlinedAt: !373)
!382 = !DILocation(line: 44, column: 7, scope: !371, inlinedAt: !373)
!383 = !DILocation(line: 149, column: 9, scope: !331, inlinedAt: !333)
!384 = !DILocation(line: 53, column: 5, scope: !385, inlinedAt: !386)
!385 = distinct !DISubprogram(name: "operator++", scope: !329, file: !329, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!386 = distinct !DILocation(line: 146, column: 51, scope: !331, inlinedAt: !333)
!387 = distinct !{!387, !356, !388, !38}
!388 = !DILocation(line: 150, column: 5, scope: !331, inlinedAt: !333)
!389 = !DILocation(line: 151, column: 3, scope: !331, inlinedAt: !333)
!390 = !DILocation(line: 44, column: 1, scope: !292)
!391 = distinct !DISubprogram(name: "rnd_discrete", scope: !1, file: !1, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!392 = !DILocation(line: 47, column: 3, scope: !391)
!393 = !DILocation(line: 47, column: 20, scope: !391)
!394 = !DILocation(line: 651, column: 11, scope: !14, inlinedAt: !395)
!395 = distinct !DILocation(line: 188, column: 78, scope: !17, inlinedAt: !396)
!396 = distinct !DILocation(line: 47, column: 16, scope: !391)
!397 = !DILocation(line: 652, column: 3, scope: !14, inlinedAt: !395)
!398 = !DILocation(line: 653, column: 25, scope: !14, inlinedAt: !395)
!399 = !DILocation(line: 303, column: 16, scope: !26, inlinedAt: !400)
!400 = distinct !DILocation(line: 653, column: 41, scope: !14, inlinedAt: !395)
!401 = !DILocation(line: 653, column: 39, scope: !14, inlinedAt: !395)
!402 = !DILocation(line: 653, column: 22, scope: !14, inlinedAt: !395)
!403 = !DILocation(line: 653, column: 75, scope: !14, inlinedAt: !395)
!404 = !DILocation(line: 653, column: 82, scope: !14, inlinedAt: !395)
!405 = !DILocation(line: 653, column: 5, scope: !14, inlinedAt: !395)
!406 = !DILocation(line: 653, column: 15, scope: !14, inlinedAt: !395)
!407 = !DILocation(line: 652, column: 35, scope: !14, inlinedAt: !395)
!408 = !DILocation(line: 652, column: 28, scope: !14, inlinedAt: !395)
!409 = distinct !{!409, !397, !410, !38}
!410 = !DILocation(line: 653, column: 84, scope: !14, inlinedAt: !395)
!411 = !DILocation(line: 654, column: 3, scope: !14, inlinedAt: !395)
!412 = !DILocation(line: 654, column: 8, scope: !14, inlinedAt: !395)
!413 = !DILocation(line: 48, column: 3, scope: !391)
!414 = !DILocation(line: 727, column: 11, scope: !415, inlinedAt: !416)
!415 = distinct !DISubprogram(name: "vector<const double *, 0>", scope: !316, file: !316, line: 1175, type: !9, scopeLine: 1175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!416 = distinct !DILocation(line: 50, column: 71, scope: !417, inlinedAt: !419)
!417 = distinct !DISubprogram(name: "param_type", scope: !418, file: !418, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!418 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__random/discrete_distribution.h", directory: "")
!419 = distinct !DILocation(line: 85, column: 80, scope: !420, inlinedAt: !421)
!420 = distinct !DISubprogram(name: "discrete_distribution", scope: !418, file: !418, line: 85, type: !9, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!421 = distinct !DILocation(line: 48, column: 35, scope: !391)
!422 = !DILocation(line: 271, column: 10, scope: !423, inlinedAt: !425)
!423 = distinct !DISubprogram(name: "__libcpp_operator_new<unsigned long>", scope: !424, file: !424, line: 269, type: !9, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!424 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/new", directory: "")
!425 = distinct !DILocation(line: 295, column: 10, scope: !426, inlinedAt: !427)
!426 = distinct !DISubprogram(name: "__libcpp_allocate", scope: !424, file: !424, line: 286, type: !9, scopeLine: 286, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!427 = distinct !DILocation(line: 125, column: 32, scope: !428, inlinedAt: !430)
!428 = distinct !DISubprogram(name: "allocate", scope: !429, file: !429, line: 119, type: !9, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!429 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator.h", directory: "")
!430 = distinct !DILocation(line: 55, column: 19, scope: !431, inlinedAt: !433)
!431 = distinct !DISubprogram(name: "__allocate_at_least<std::__1::allocator<double> >", scope: !432, file: !432, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!432 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocate_at_least.h", directory: "")
!433 = distinct !DILocation(line: 741, column: 25, scope: !434, inlinedAt: !435)
!434 = distinct !DISubprogram(name: "__vallocate", scope: !316, file: !316, line: 738, type: !9, scopeLine: 738, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!435 = distinct !DILocation(line: 759, column: 7, scope: !436, inlinedAt: !437)
!436 = distinct !DISubprogram(name: "__init_with_size<const double *, const double *>", scope: !316, file: !316, line: 755, type: !9, scopeLine: 755, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!437 = distinct !DILocation(line: 1177, column: 3, scope: !415, inlinedAt: !416)
!438 = !DILocation(line: 728, column: 46, scope: !415, inlinedAt: !416)
!439 = !DILocation(line: 742, column: 23, scope: !434, inlinedAt: !435)
!440 = !{!441, !320, i64 0}
!441 = !{!"_ZTSNSt3__16vectorIdNS_9allocatorIdEEEE", !320, i64 0, !320, i64 8, !442, i64 16}
!442 = !{!"_ZTSNSt3__117__compressed_pairIPdNS_9allocatorIdEEEE", !443, i64 0}
!443 = !{!"_ZTSNSt3__122__compressed_pair_elemIPdLi0ELb0EEE", !320, i64 0}
!444 = !DILocation(line: 744, column: 34, scope: !434, inlinedAt: !435)
!445 = !DILocation(line: 744, column: 23, scope: !434, inlinedAt: !435)
!446 = !{!320, !320, i64 0}
!447 = !DILocation(line: 212, column: 5, scope: !448, inlinedAt: !450)
!448 = distinct !DISubprogram(name: "__constexpr_memmove<double, const double, 0>", scope: !449, file: !449, line: 195, type: !9, scopeLine: 195, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!449 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__string/constexpr_c_functions.h", directory: "")
!450 = distinct !DILocation(line: 66, column: 3, scope: !451, inlinedAt: !453)
!451 = distinct !DISubprogram(name: "__copy_trivial_impl<const double, double>", scope: !452, file: !452, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!452 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy_move_common.h", directory: "")
!453 = distinct !DILocation(line: 104, column: 12, scope: !454, inlinedAt: !456)
!454 = distinct !DISubprogram(name: "operator()<const double, double, 0>", scope: !455, file: !455, line: 103, type: !9, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!455 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/copy.h", directory: "")
!456 = distinct !DILocation(line: 109, column: 19, scope: !457, inlinedAt: !458)
!457 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial>, const double *, const double *, double *, 0>", scope: !452, file: !452, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!458 = distinct !DILocation(line: 133, column: 10, scope: !459, inlinedAt: !460)
!459 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__copy_loop<std::__1::_ClassicAlgPolicy>, std::__1::__copy_trivial, const double *, const double *, double *>", scope: !452, file: !452, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!460 = distinct !DILocation(line: 111, column: 10, scope: !461, inlinedAt: !462)
!461 = distinct !DISubprogram(name: "__copy<std::__1::_ClassicAlgPolicy, const double *, const double *, double *>", scope: !455, file: !455, line: 110, type: !9, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!462 = distinct !DILocation(line: 118, column: 10, scope: !463, inlinedAt: !464)
!463 = distinct !DISubprogram(name: "copy<const double *, double *>", scope: !455, file: !455, line: 117, type: !9, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!464 = distinct !DILocation(line: 584, column: 12, scope: !465, inlinedAt: !467)
!465 = distinct !DISubprogram(name: "__uninitialized_allocator_copy_impl<std::__1::allocator<double>, const double, double, double, nullptr>", scope: !466, file: !466, line: 574, type: !9, scopeLine: 574, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!466 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/uninitialized_algorithms.h", directory: "")
!467 = distinct !DILocation(line: 592, column: 28, scope: !468, inlinedAt: !469)
!468 = distinct !DISubprogram(name: "__uninitialized_allocator_copy<std::__1::allocator<double>, const double *, const double *, double *>", scope: !466, file: !466, line: 590, type: !9, scopeLine: 590, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!469 = distinct !DILocation(line: 1082, column: 17, scope: !470, inlinedAt: !471)
!470 = distinct !DISubprogram(name: "__construct_at_end<const double *, const double *>", scope: !316, file: !316, line: 1080, type: !9, scopeLine: 1080, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!471 = distinct !DILocation(line: 760, column: 7, scope: !436, inlinedAt: !437)
!472 = !DILocation(line: 882, column: 19, scope: !473, inlinedAt: !474)
!473 = distinct !DISubprogram(name: "~_ConstructTransaction", scope: !316, file: !316, line: 881, type: !9, scopeLine: 881, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!474 = distinct !DILocation(line: 1083, column: 1, scope: !470, inlinedAt: !471)
!475 = !{!441, !320, i64 8}
!476 = !DILocation(line: 50, column: 104, scope: !417, inlinedAt: !419)
!477 = !DILocation(line: 50, scope: !417, inlinedAt: !419)
!478 = !DILocation(line: 0, scope: !391)
!479 = !DILocation(line: 50, column: 114, scope: !417, inlinedAt: !419)
!480 = !DILocation(line: 489, column: 18, scope: !481, inlinedAt: !482)
!481 = distinct !DISubprogram(name: "operator()", scope: !316, file: !316, line: 488, type: !9, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!482 = distinct !DILocation(line: 501, column: 67, scope: !483, inlinedAt: !484)
!483 = distinct !DISubprogram(name: "~vector", scope: !316, file: !316, line: 501, type: !9, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!484 = distinct !DILocation(line: 50, column: 114, scope: !417, inlinedAt: !419)
!485 = !DILocation(line: 489, column: 27, scope: !481, inlinedAt: !482)
!486 = !DILocation(line: 489, column: 11, scope: !481, inlinedAt: !482)
!487 = !DILocation(line: 96, column: 12, scope: !488, inlinedAt: !489)
!488 = distinct !DISubprogram(name: "operator()<std::__1::mersenne_twister_engine<unsigned long, 32UL, 624UL, 397UL, 31UL, 2567483615UL, 11UL, 4294967295UL, 7UL, 2636928640UL, 15UL, 4022730752UL, 18UL, 1812433253UL> >", scope: !418, file: !418, line: 95, type: !9, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!489 = distinct !DILocation(line: 49, column: 10, scope: !391)
!490 = !DILocation(line: 489, column: 18, scope: !481, inlinedAt: !491)
!491 = distinct !DILocation(line: 501, column: 67, scope: !483, inlinedAt: !492)
!492 = distinct !DILocation(line: 38, column: 30, scope: !493, inlinedAt: !494)
!493 = distinct !DISubprogram(name: "~param_type", scope: !418, file: !418, line: 38, type: !9, scopeLine: 38, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!494 = distinct !DILocation(line: 31, column: 28, scope: !495, inlinedAt: !496)
!495 = distinct !DISubprogram(name: "~discrete_distribution", scope: !418, file: !418, line: 31, type: !9, scopeLine: 31, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!496 = distinct !DILocation(line: 50, column: 1, scope: !391)
!497 = !DILocation(line: 489, column: 27, scope: !481, inlinedAt: !491)
!498 = !DILocation(line: 489, column: 11, scope: !481, inlinedAt: !491)
!499 = !DILocation(line: 927, column: 18, scope: !500, inlinedAt: !501)
!500 = distinct !DISubprogram(name: "__base_destruct_at_end", scope: !316, file: !316, line: 923, type: !9, scopeLine: 923, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!501 = distinct !DILocation(line: 920, column: 5, scope: !502, inlinedAt: !503)
!502 = distinct !DISubprogram(name: "__clear", scope: !316, file: !316, line: 919, type: !9, scopeLine: 919, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!503 = distinct !DILocation(line: 490, column: 16, scope: !481, inlinedAt: !491)
!504 = !DILocation(line: 280, column: 3, scope: !505, inlinedAt: !506)
!505 = distinct !DISubprogram(name: "__libcpp_operator_delete<void *>", scope: !424, file: !424, line: 278, type: !9, scopeLine: 278, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!506 = distinct !DILocation(line: 302, column: 10, scope: !507, inlinedAt: !508)
!507 = distinct !DISubprogram(name: "__do_deallocate_handle_size<>", scope: !424, file: !424, line: 299, type: !9, scopeLine: 299, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!508 = distinct !DILocation(line: 317, column: 12, scope: !509, inlinedAt: !510)
!509 = distinct !DISubprogram(name: "__libcpp_deallocate", scope: !424, file: !424, line: 308, type: !9, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!510 = distinct !DILocation(line: 139, column: 7, scope: !511, inlinedAt: !512)
!511 = distinct !DISubprogram(name: "deallocate", scope: !429, file: !429, line: 135, type: !9, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!512 = distinct !DILocation(line: 289, column: 9, scope: !513, inlinedAt: !515)
!513 = distinct !DISubprogram(name: "deallocate", scope: !514, file: !514, line: 288, type: !9, scopeLine: 288, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!514 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__memory/allocator_traits.h", directory: "")
!515 = distinct !DILocation(line: 492, column: 9, scope: !481, inlinedAt: !491)
!516 = !DILocation(line: 493, column: 7, scope: !481, inlinedAt: !491)
!517 = !DILocation(line: 50, column: 1, scope: !391)
!518 = !DILocation(line: 489, column: 18, scope: !481, inlinedAt: !519)
!519 = distinct !DILocation(line: 501, column: 67, scope: !483, inlinedAt: !520)
!520 = distinct !DILocation(line: 38, column: 30, scope: !493, inlinedAt: !521)
!521 = distinct !DILocation(line: 31, column: 28, scope: !495, inlinedAt: !522)
!522 = distinct !DILocation(line: 50, column: 1, scope: !391)
!523 = !DILocation(line: 489, column: 27, scope: !481, inlinedAt: !519)
!524 = !DILocation(line: 489, column: 11, scope: !481, inlinedAt: !519)
!525 = !DILocation(line: 927, column: 18, scope: !500, inlinedAt: !526)
!526 = distinct !DILocation(line: 920, column: 5, scope: !502, inlinedAt: !527)
!527 = distinct !DILocation(line: 490, column: 16, scope: !481, inlinedAt: !519)
!528 = !DILocation(line: 280, column: 3, scope: !505, inlinedAt: !529)
!529 = distinct !DILocation(line: 302, column: 10, scope: !507, inlinedAt: !530)
!530 = distinct !DILocation(line: 317, column: 12, scope: !509, inlinedAt: !531)
!531 = distinct !DILocation(line: 139, column: 7, scope: !511, inlinedAt: !532)
!532 = distinct !DILocation(line: 289, column: 9, scope: !513, inlinedAt: !533)
!533 = distinct !DILocation(line: 492, column: 9, scope: !481, inlinedAt: !519)
!534 = !DILocation(line: 493, column: 7, scope: !481, inlinedAt: !519)
!535 = distinct !DISubprogram(name: "operator()<std::__1::linear_congruential_engine<unsigned long, 48271UL, 0UL, 2147483647UL> >", scope: !157, file: !157, line: 210, type: !9, scopeLine: 211, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!536 = !DILocation(line: 155, column: 58, scope: !537, inlinedAt: !538)
!537 = distinct !DISubprogram(name: "b", scope: !157, file: !157, line: 155, type: !9, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!538 = distinct !DILocation(line: 214, column: 40, scope: !535)
!539 = !DILocation(line: 154, column: 58, scope: !540, inlinedAt: !541)
!540 = distinct !DISubprogram(name: "a", scope: !157, file: !157, line: 154, type: !9, scopeLine: 154, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!541 = distinct !DILocation(line: 214, column: 61, scope: !535)
!542 = !DILocation(line: 214, column: 45, scope: !535)
!543 = !DILocation(line: 214, column: 66, scope: !535)
!544 = !DILocation(line: 215, column: 12, scope: !535)
!545 = !DILocation(line: 215, column: 7, scope: !535)
!546 = !DILocation(line: 219, column: 12, scope: !535)
!547 = !DILocation(line: 219, column: 7, scope: !535)
!548 = !DILocation(line: 113, column: 5, scope: !549, inlinedAt: !550)
!549 = distinct !DISubprogram(name: "__eval", scope: !157, file: !157, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!550 = distinct !DILocation(line: 67, column: 59, scope: !551, inlinedAt: !552)
!551 = distinct !DISubprogram(name: "operator()", scope: !157, file: !157, line: 67, type: !9, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!552 = distinct !DILocation(line: 220, column: 37, scope: !535)
!553 = !DILocation(line: 224, column: 79, scope: !554, inlinedAt: !555)
!554 = distinct !DISubprogram(name: "operator()", scope: !144, file: !144, line: 223, type: !9, scopeLine: 223, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!555 = distinct !DILocation(line: 114, column: 13, scope: !549, inlinedAt: !550)
!556 = !DILocation(line: 85, column: 80, scope: !557, inlinedAt: !558)
!557 = distinct !DISubprogram(name: "next", scope: !144, file: !144, line: 85, type: !9, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!558 = distinct !DILocation(line: 224, column: 44, scope: !554, inlinedAt: !555)
!559 = !DILocation(line: 85, column: 93, scope: !557, inlinedAt: !558)
!560 = !DILocation(line: 114, column: 20, scope: !549, inlinedAt: !550)
!561 = !DILocation(line: 115, column: 18, scope: !549, inlinedAt: !550)
!562 = !DILocation(line: 115, column: 5, scope: !549, inlinedAt: !550)
!563 = distinct !{!563, !548, !564, !38}
!564 = !DILocation(line: 115, column: 26, scope: !549, inlinedAt: !550)
!565 = !DILocation(line: 120, column: 10, scope: !549, inlinedAt: !550)
!566 = !DILocation(line: 116, column: 9, scope: !549, inlinedAt: !550)
!567 = !DILocation(line: 122, column: 3, scope: !549, inlinedAt: !550)
!568 = !{i32 0, i32 33}
!569 = !DILocation(line: 221, column: 23, scope: !535)
!570 = !DILocation(line: 222, column: 49, scope: !535)
!571 = !DILocation(line: 222, column: 13, scope: !535)
!572 = !DILocation(line: 222, column: 67, scope: !535)
!573 = !DILocation(line: 222, column: 7, scope: !535)
!574 = !DILocation(line: 0, scope: !535)
!575 = !DILocation(line: 77, column: 30, scope: !576, inlinedAt: !577)
!576 = distinct !DISubprogram(name: "__independent_bits_engine", scope: !157, file: !157, line: 75, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!577 = distinct !DILocation(line: 224, column: 8, scope: !535)
!578 = !DILocation(line: 77, column: 16, scope: !576, inlinedAt: !577)
!579 = !DILocation(line: 77, column: 36, scope: !576, inlinedAt: !577)
!580 = !DILocation(line: 77, column: 24, scope: !576, inlinedAt: !577)
!581 = !DILocation(line: 77, column: 22, scope: !576, inlinedAt: !577)
!582 = !DILocation(line: 78, column: 16, scope: !576, inlinedAt: !577)
!583 = !DILocation(line: 81, column: 12, scope: !576, inlinedAt: !577)
!584 = !DILocation(line: 85, column: 11, scope: !576, inlinedAt: !577)
!585 = !DILocation(line: 85, column: 27, scope: !576, inlinedAt: !577)
!586 = !DILocation(line: 85, column: 19, scope: !576, inlinedAt: !577)
!587 = !DILocation(line: 85, column: 7, scope: !576, inlinedAt: !577)
!588 = !DILocation(line: 86, column: 5, scope: !576, inlinedAt: !577)
!589 = !DILocation(line: 87, column: 18, scope: !576, inlinedAt: !577)
!590 = !DILocation(line: 89, column: 30, scope: !576, inlinedAt: !577)
!591 = !DILocation(line: 89, column: 7, scope: !576, inlinedAt: !577)
!592 = !DILocation(line: 93, column: 23, scope: !576, inlinedAt: !577)
!593 = !DILocation(line: 0, scope: !576, inlinedAt: !577)
!594 = !DILocation(line: 93, column: 16, scope: !576, inlinedAt: !577)
!595 = !DILocation(line: 95, column: 28, scope: !576, inlinedAt: !577)
!596 = !DILocation(line: 95, column: 18, scope: !576, inlinedAt: !577)
!597 = !DILocation(line: 95, column: 34, scope: !576, inlinedAt: !577)
!598 = !DILocation(line: 98, column: 20, scope: !576, inlinedAt: !577)
!599 = !DILocation(line: 98, column: 14, scope: !576, inlinedAt: !577)
!600 = !DILocation(line: 99, column: 14, scope: !576, inlinedAt: !577)
!601 = !DILocation(line: 111, column: 3, scope: !549, inlinedAt: !602)
!602 = distinct !DILocation(line: 67, column: 59, scope: !551, inlinedAt: !603)
!603 = distinct !DILocation(line: 227, column: 11, scope: !535)
!604 = !DILocation(line: 122, column: 3, scope: !549, inlinedAt: !602)
!605 = !DILocation(line: 127, column: 9, scope: !549, inlinedAt: !602)
!606 = !DILocation(line: 124, column: 5, scope: !549, inlinedAt: !602)
!607 = !DILocation(line: 224, column: 79, scope: !554, inlinedAt: !608)
!608 = distinct !DILocation(line: 125, column: 13, scope: !549, inlinedAt: !602)
!609 = !DILocation(line: 85, column: 80, scope: !557, inlinedAt: !610)
!610 = distinct !DILocation(line: 224, column: 44, scope: !554, inlinedAt: !608)
!611 = !DILocation(line: 85, column: 93, scope: !557, inlinedAt: !610)
!612 = !DILocation(line: 125, column: 20, scope: !549, inlinedAt: !602)
!613 = !DILocation(line: 126, column: 18, scope: !549, inlinedAt: !602)
!614 = !DILocation(line: 126, column: 5, scope: !549, inlinedAt: !602)
!615 = distinct !{!615, !606, !616, !38}
!616 = !DILocation(line: 126, column: 26, scope: !549, inlinedAt: !602)
!617 = !DILocation(line: 131, column: 17, scope: !549, inlinedAt: !602)
!618 = !DILocation(line: 131, column: 10, scope: !549, inlinedAt: !602)
!619 = !DILocation(line: 122, column: 40, scope: !549, inlinedAt: !602)
!620 = !DILocation(line: 122, column: 32, scope: !549, inlinedAt: !602)
!621 = distinct !{!621, !622, !623, !38}
!622 = !DILocation(line: 226, column: 3, scope: !535)
!623 = !DILocation(line: 228, column: 23, scope: !535)
!624 = !DILocation(line: 228, column: 16, scope: !535)
!625 = !DILocation(line: 228, column: 3, scope: !535)
!626 = distinct !{!626, !606, !616, !38}
!627 = !DILocation(line: 116, column: 9, scope: !549, inlinedAt: !602)
!628 = !DILocation(line: 113, column: 5, scope: !549, inlinedAt: !602)
!629 = !DILocation(line: 224, column: 79, scope: !554, inlinedAt: !630)
!630 = distinct !DILocation(line: 114, column: 13, scope: !549, inlinedAt: !602)
!631 = !DILocation(line: 85, column: 80, scope: !557, inlinedAt: !632)
!632 = distinct !DILocation(line: 224, column: 44, scope: !554, inlinedAt: !630)
!633 = !DILocation(line: 85, column: 93, scope: !557, inlinedAt: !632)
!634 = !DILocation(line: 114, column: 20, scope: !549, inlinedAt: !602)
!635 = !DILocation(line: 115, column: 18, scope: !549, inlinedAt: !602)
!636 = !DILocation(line: 115, column: 5, scope: !549, inlinedAt: !602)
!637 = distinct !{!637, !628, !638, !38}
!638 = !DILocation(line: 115, column: 26, scope: !549, inlinedAt: !602)
!639 = distinct !{!639, !601, !640, !38}
!640 = !DILocation(line: 121, column: 3, scope: !549, inlinedAt: !602)
!641 = distinct !{!641, !642}
!642 = !{!"llvm.loop.unroll.disable"}
!643 = distinct !{!643, !628, !638, !38}
!644 = !DILocation(line: 120, column: 17, scope: !549, inlinedAt: !602)
!645 = !DILocation(line: 120, column: 10, scope: !549, inlinedAt: !602)
!646 = distinct !{!646, !601, !640, !38}
!647 = distinct !{!647, !642}
!648 = distinct !{!648, !604, !649, !38}
!649 = !DILocation(line: 132, column: 3, scope: !549, inlinedAt: !602)
!650 = distinct !{!650, !604, !649, !38}
!651 = !DILocation(line: 111, column: 37, scope: !549, inlinedAt: !602)
!652 = !DILocation(line: 111, column: 28, scope: !549, inlinedAt: !602)
!653 = !DILocation(line: 229, column: 39, scope: !535)
!654 = !DILocation(line: 230, column: 1, scope: !535)
!655 = distinct !DISubprogram(name: "operator()<std::__1::mersenne_twister_engine<unsigned long, 64UL, 312UL, 156UL, 31UL, 13043109905998158313UL, 29UL, 6148914691236517205UL, 17UL, 8202884508482404352UL, 37UL, 18444473444759240704UL, 43UL, 6364136223846793005UL> >", scope: !211, file: !211, line: 110, type: !9, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!656 = !DILocation(line: 113, column: 7, scope: !655)
!657 = !{i8 0, i8 2}
!658 = !DILocation(line: 737, column: 31, scope: !659, inlinedAt: !660)
!659 = distinct !DISubprogram(name: "operator()", scope: !15, file: !15, line: 736, type: !9, scopeLine: 736, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!660 = distinct !DILocation(line: 41, column: 26, scope: !661, inlinedAt: !662)
!661 = distinct !DISubprogram(name: "generate_canonical<double, 53UL, std::__1::mersenne_twister_engine<unsigned long, 64UL, 312UL, 156UL, 31UL, 13043109905998158313UL, 29UL, 6148914691236517205UL, 17UL, 8202884508482404352UL, 37UL, 18444473444759240704UL, 43UL, 6364136223846793005UL> >", scope: !53, file: !53, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!662 = distinct !DILocation(line: 103, column: 32, scope: !663, inlinedAt: !664)
!663 = distinct !DISubprogram(name: "operator()<std::__1::mersenne_twister_engine<unsigned long, 64UL, 312UL, 156UL, 31UL, 13043109905998158313UL, 29UL, 6148914691236517205UL, 17UL, 8202884508482404352UL, 37UL, 18444473444759240704UL, 43UL, 6364136223846793005UL> >", scope: !56, file: !56, line: 101, type: !9, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!664 = distinct !DILocation(line: 73, column: 12, scope: !665, inlinedAt: !666)
!665 = distinct !DISubprogram(name: "operator()<std::__1::mersenne_twister_engine<unsigned long, 64UL, 312UL, 156UL, 31UL, 13043109905998158313UL, 29UL, 6148914691236517205UL, 17UL, 8202884508482404352UL, 37UL, 18444473444759240704UL, 43UL, 6364136223846793005UL> >", scope: !56, file: !56, line: 72, type: !9, scopeLine: 72, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!666 = distinct !DILocation(line: 122, column: 13, scope: !655)
!667 = !DILocation(line: 121, column: 5, scope: !655)
!668 = !DILocation(line: 114, column: 14, scope: !655)
!669 = !DILocation(line: 115, column: 16, scope: !655)
!670 = !{!219, !216, i64 16}
!671 = !DILocation(line: 116, column: 3, scope: !655)
!672 = !DILocation(line: 737, column: 36, scope: !659, inlinedAt: !660)
!673 = !DILocation(line: 737, column: 41, scope: !659, inlinedAt: !660)
!674 = !DILocation(line: 739, column: 31, scope: !659, inlinedAt: !660)
!675 = !DILocation(line: 739, column: 42, scope: !659, inlinedAt: !660)
!676 = !DILocation(line: 739, column: 56, scope: !659, inlinedAt: !660)
!677 = !DILocation(line: 739, column: 66, scope: !659, inlinedAt: !660)
!678 = !DILocation(line: 739, column: 53, scope: !659, inlinedAt: !660)
!679 = !DILocation(line: 740, column: 36, scope: !659, inlinedAt: !660)
!680 = !DILocation(line: 740, column: 43, scope: !659, inlinedAt: !660)
!681 = !DILocation(line: 741, column: 30, scope: !659, inlinedAt: !660)
!682 = !DILocation(line: 303, column: 16, scope: !683, inlinedAt: !684)
!683 = distinct !DISubprogram(name: "__rshift<1UL, 0>", scope: !15, file: !15, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!684 = distinct !DILocation(line: 741, column: 42, scope: !659, inlinedAt: !660)
!685 = !DILocation(line: 741, column: 40, scope: !659, inlinedAt: !660)
!686 = !DILocation(line: 741, column: 67, scope: !659, inlinedAt: !660)
!687 = !DILocation(line: 741, column: 60, scope: !659, inlinedAt: !660)
!688 = !DILocation(line: 741, column: 28, scope: !659, inlinedAt: !660)
!689 = !DILocation(line: 742, column: 35, scope: !659, inlinedAt: !660)
!690 = !DILocation(line: 742, column: 30, scope: !659, inlinedAt: !660)
!691 = !DILocation(line: 303, column: 16, scope: !692, inlinedAt: !693)
!692 = distinct !DISubprogram(name: "__rshift<29UL, 0>", scope: !15, file: !15, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!693 = distinct !DILocation(line: 742, column: 44, scope: !659, inlinedAt: !660)
!694 = !DILocation(line: 742, column: 70, scope: !659, inlinedAt: !660)
!695 = !DILocation(line: 742, column: 41, scope: !659, inlinedAt: !660)
!696 = !DILocation(line: 743, column: 28, scope: !659, inlinedAt: !660)
!697 = !DILocation(line: 293, column: 17, scope: !698, inlinedAt: !699)
!698 = distinct !DISubprogram(name: "__lshift<17UL, 0>", scope: !15, file: !15, line: 292, type: !9, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!699 = distinct !DILocation(line: 744, column: 10, scope: !659, inlinedAt: !660)
!700 = !DILocation(line: 744, column: 29, scope: !659, inlinedAt: !660)
!701 = !DILocation(line: 744, column: 7, scope: !659, inlinedAt: !660)
!702 = !DILocation(line: 293, column: 17, scope: !703, inlinedAt: !704)
!703 = distinct !DISubprogram(name: "__lshift<37UL, 0>", scope: !15, file: !15, line: 292, type: !9, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!704 = distinct !DILocation(line: 745, column: 10, scope: !659, inlinedAt: !660)
!705 = !DILocation(line: 745, column: 29, scope: !659, inlinedAt: !660)
!706 = !DILocation(line: 745, column: 7, scope: !659, inlinedAt: !660)
!707 = !DILocation(line: 303, column: 16, scope: !708, inlinedAt: !709)
!708 = distinct !DISubprogram(name: "__rshift<43UL, 0>", scope: !15, file: !15, line: 302, type: !9, scopeLine: 302, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!709 = distinct !DILocation(line: 746, column: 16, scope: !659, inlinedAt: !660)
!710 = !DILocation(line: 746, column: 14, scope: !659, inlinedAt: !660)
!711 = !DILocation(line: 41, column: 26, scope: !661, inlinedAt: !662)
!712 = !DILocation(line: 44, column: 15, scope: !661, inlinedAt: !662)
!713 = !DILocation(line: 103, column: 107, scope: !663, inlinedAt: !664)
!714 = !DILocation(line: 737, column: 41, scope: !659, inlinedAt: !715)
!715 = distinct !DILocation(line: 41, column: 26, scope: !661, inlinedAt: !716)
!716 = distinct !DILocation(line: 103, column: 32, scope: !663, inlinedAt: !717)
!717 = distinct !DILocation(line: 73, column: 12, scope: !665, inlinedAt: !718)
!718 = distinct !DILocation(line: 123, column: 13, scope: !655)
!719 = !DILocation(line: 739, column: 31, scope: !659, inlinedAt: !715)
!720 = !DILocation(line: 739, column: 42, scope: !659, inlinedAt: !715)
!721 = !DILocation(line: 739, column: 56, scope: !659, inlinedAt: !715)
!722 = !DILocation(line: 739, column: 66, scope: !659, inlinedAt: !715)
!723 = !DILocation(line: 739, column: 53, scope: !659, inlinedAt: !715)
!724 = !DILocation(line: 740, column: 43, scope: !659, inlinedAt: !715)
!725 = !DILocation(line: 741, column: 30, scope: !659, inlinedAt: !715)
!726 = !DILocation(line: 303, column: 16, scope: !683, inlinedAt: !727)
!727 = distinct !DILocation(line: 741, column: 42, scope: !659, inlinedAt: !715)
!728 = !DILocation(line: 741, column: 40, scope: !659, inlinedAt: !715)
!729 = !DILocation(line: 741, column: 67, scope: !659, inlinedAt: !715)
!730 = !DILocation(line: 741, column: 60, scope: !659, inlinedAt: !715)
!731 = !DILocation(line: 741, column: 28, scope: !659, inlinedAt: !715)
!732 = !DILocation(line: 303, column: 16, scope: !692, inlinedAt: !733)
!733 = distinct !DILocation(line: 742, column: 44, scope: !659, inlinedAt: !715)
!734 = !DILocation(line: 742, column: 70, scope: !659, inlinedAt: !715)
!735 = !DILocation(line: 742, column: 41, scope: !659, inlinedAt: !715)
!736 = !DILocation(line: 743, column: 28, scope: !659, inlinedAt: !715)
!737 = !DILocation(line: 293, column: 17, scope: !698, inlinedAt: !738)
!738 = distinct !DILocation(line: 744, column: 10, scope: !659, inlinedAt: !715)
!739 = !DILocation(line: 744, column: 29, scope: !659, inlinedAt: !715)
!740 = !DILocation(line: 744, column: 7, scope: !659, inlinedAt: !715)
!741 = !DILocation(line: 293, column: 17, scope: !703, inlinedAt: !742)
!742 = distinct !DILocation(line: 745, column: 10, scope: !659, inlinedAt: !715)
!743 = !DILocation(line: 745, column: 29, scope: !659, inlinedAt: !715)
!744 = !DILocation(line: 745, column: 7, scope: !659, inlinedAt: !715)
!745 = !DILocation(line: 303, column: 16, scope: !708, inlinedAt: !746)
!746 = distinct !DILocation(line: 746, column: 16, scope: !659, inlinedAt: !715)
!747 = !DILocation(line: 746, column: 14, scope: !659, inlinedAt: !715)
!748 = !DILocation(line: 41, column: 26, scope: !661, inlinedAt: !716)
!749 = !DILocation(line: 44, column: 15, scope: !661, inlinedAt: !716)
!750 = !DILocation(line: 103, column: 107, scope: !663, inlinedAt: !717)
!751 = !DILocation(line: 124, column: 29, scope: !655)
!752 = !DILocation(line: 124, column: 23, scope: !655)
!753 = !DILocation(line: 125, column: 18, scope: !655)
!754 = !DILocation(line: 125, column: 22, scope: !655)
!755 = !DILocation(line: 125, column: 5, scope: !655)
!756 = distinct !{!756, !667, !757, !38}
!757 = !DILocation(line: 125, column: 33, scope: !655)
!758 = !DILocation(line: 126, column: 39, scope: !655)
!759 = !DILocation(line: 126, column: 37, scope: !655)
!760 = !DILocation(line: 126, column: 53, scope: !655)
!761 = !DILocation(line: 126, column: 24, scope: !655)
!762 = !DILocation(line: 127, column: 28, scope: !655)
!763 = !DILocation(line: 127, column: 5, scope: !655)
!764 = !DILocation(line: 127, column: 22, scope: !655)
!765 = !DILocation(line: 128, column: 22, scope: !655)
!766 = !DILocation(line: 129, column: 28, scope: !655)
!767 = !DILocation(line: 0, scope: !655)
!768 = !DILocation(line: 48, column: 63, scope: !769, inlinedAt: !770)
!769 = distinct !DISubprogram(name: "stddev", scope: !211, file: !211, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!770 = distinct !DILocation(line: 131, column: 21, scope: !655)
!771 = !{!220, !216, i64 8}
!772 = !DILocation(line: 47, column: 61, scope: !773, inlinedAt: !774)
!773 = distinct !DISubprogram(name: "mean", scope: !211, file: !211, line: 47, type: !9, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!774 = distinct !DILocation(line: 131, column: 36, scope: !655)
!775 = !{!220, !216, i64 0}
!776 = !DILocation(line: 131, column: 30, scope: !655)
!777 = !DILocation(line: 131, column: 3, scope: !655)
!778 = distinct !DISubprogram(name: "generate_canonical<double, 53UL, std::__1::subtract_with_carry_engine<unsigned long, 24UL, 10UL, 24UL> >", scope: !53, file: !53, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!779 = !DILocation(line: 191, column: 35, scope: !780, inlinedAt: !781)
!780 = distinct !DISubprogram(name: "operator()", scope: !238, file: !238, line: 190, type: !9, scopeLine: 190, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!781 = distinct !DILocation(line: 41, column: 26, scope: !778)
!782 = !DILocation(line: 191, column: 40, scope: !780, inlinedAt: !781)
!783 = !DILocation(line: 191, column: 55, scope: !780, inlinedAt: !781)
!784 = !DILocation(line: 191, column: 29, scope: !780, inlinedAt: !781)
!785 = !DILocation(line: 192, column: 29, scope: !780, inlinedAt: !781)
!786 = !DILocation(line: 193, column: 29, scope: !780, inlinedAt: !781)
!787 = !DILocation(line: 193, column: 34, scope: !780, inlinedAt: !781)
!788 = !DILocation(line: 193, scope: !780, inlinedAt: !781)
!789 = !DILocation(line: 193, column: 48, scope: !780, inlinedAt: !781)
!790 = !DILocation(line: 193, column: 46, scope: !780, inlinedAt: !781)
!791 = !DILocation(line: 193, column: 60, scope: !780, inlinedAt: !781)
!792 = !DILocation(line: 194, column: 37, scope: !780, inlinedAt: !781)
!793 = !DILocation(line: 193, column: 55, scope: !780, inlinedAt: !781)
!794 = !DILocation(line: 194, column: 42, scope: !780, inlinedAt: !781)
!795 = !DILocation(line: 194, column: 50, scope: !780, inlinedAt: !781)
!796 = !DILocation(line: 194, column: 27, scope: !780, inlinedAt: !781)
!797 = !DILocation(line: 195, column: 27, scope: !780, inlinedAt: !781)
!798 = !DILocation(line: 196, column: 30, scope: !780, inlinedAt: !781)
!799 = !DILocation(line: 196, column: 35, scope: !780, inlinedAt: !781)
!800 = !DILocation(line: 196, column: 40, scope: !780, inlinedAt: !781)
!801 = !DILocation(line: 196, column: 27, scope: !780, inlinedAt: !781)
!802 = !DILocation(line: 197, column: 10, scope: !780, inlinedAt: !781)
!803 = !DILocation(line: 191, column: 55, scope: !780, inlinedAt: !804)
!804 = distinct !DILocation(line: 43, column: 14, scope: !778)
!805 = !DILocation(line: 191, column: 29, scope: !780, inlinedAt: !804)
!806 = !DILocation(line: 192, column: 29, scope: !780, inlinedAt: !804)
!807 = !DILocation(line: 193, scope: !780, inlinedAt: !804)
!808 = !DILocation(line: 193, column: 29, scope: !780, inlinedAt: !804)
!809 = !DILocation(line: 193, column: 48, scope: !780, inlinedAt: !804)
!810 = !DILocation(line: 193, column: 46, scope: !780, inlinedAt: !804)
!811 = !DILocation(line: 193, column: 60, scope: !780, inlinedAt: !804)
!812 = !DILocation(line: 194, column: 37, scope: !780, inlinedAt: !804)
!813 = !DILocation(line: 193, column: 55, scope: !780, inlinedAt: !804)
!814 = !DILocation(line: 194, column: 42, scope: !780, inlinedAt: !804)
!815 = !DILocation(line: 194, column: 50, scope: !780, inlinedAt: !804)
!816 = !DILocation(line: 194, column: 27, scope: !780, inlinedAt: !804)
!817 = !DILocation(line: 195, column: 27, scope: !780, inlinedAt: !804)
!818 = !DILocation(line: 196, column: 35, scope: !780, inlinedAt: !804)
!819 = !DILocation(line: 196, column: 40, scope: !780, inlinedAt: !804)
!820 = !DILocation(line: 191, column: 40, scope: !780, inlinedAt: !804)
!821 = !DILocation(line: 196, column: 27, scope: !780, inlinedAt: !804)
!822 = !DILocation(line: 43, column: 13, scope: !778)
!823 = !DILocation(line: 41, column: 26, scope: !778)
!824 = !DILocation(line: 43, column: 10, scope: !778)
!825 = !DILocation(line: 44, column: 15, scope: !778)
!826 = !DILocation(line: 44, column: 3, scope: !778)
!827 = distinct !DISubprogram(name: "operator()<std::__1::mersenne_twister_engine<unsigned long, 32UL, 624UL, 397UL, 31UL, 2567483615UL, 11UL, 4294967295UL, 7UL, 2636928640UL, 15UL, 4022730752UL, 18UL, 1812433253UL> >", scope: !157, file: !157, line: 210, type: !9, scopeLine: 211, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!828 = !DILocation(line: 155, column: 58, scope: !829, inlinedAt: !830)
!829 = distinct !DISubprogram(name: "b", scope: !157, file: !157, line: 155, type: !9, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!830 = distinct !DILocation(line: 214, column: 40, scope: !827)
!831 = !DILocation(line: 154, column: 58, scope: !832, inlinedAt: !833)
!832 = distinct !DISubprogram(name: "a", scope: !157, file: !157, line: 154, type: !9, scopeLine: 154, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!833 = distinct !DILocation(line: 214, column: 61, scope: !827)
!834 = !DILocation(line: 214, column: 45, scope: !827)
!835 = !DILocation(line: 214, column: 66, scope: !827)
!836 = !DILocation(line: 215, column: 12, scope: !827)
!837 = !DILocation(line: 215, column: 7, scope: !827)
!838 = !DILocation(line: 219, column: 12, scope: !827)
!839 = !DILocation(line: 219, column: 7, scope: !827)
!840 = !DILocation(line: 220, column: 37, scope: !827)
!841 = !DILocation(line: 76, column: 7, scope: !842, inlinedAt: !843)
!842 = distinct !DISubprogram(name: "__independent_bits_engine", scope: !157, file: !157, line: 75, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!843 = distinct !DILocation(line: 220, column: 37, scope: !827)
!844 = !DILocation(line: 76, column: 18, scope: !842, inlinedAt: !843)
!845 = !DILocation(line: 0, scope: !842, inlinedAt: !843)
!846 = !DILocation(line: 67, column: 59, scope: !847, inlinedAt: !848)
!847 = distinct !DISubprogram(name: "operator()", scope: !157, file: !157, line: 67, type: !9, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!848 = distinct !DILocation(line: 220, column: 37, scope: !827)
!849 = !DILocation(line: 220, column: 5, scope: !827)
!850 = !DILocation(line: 58, column: 7, scope: !851, inlinedAt: !853)
!851 = distinct !DISubprogram(name: "__countl_zero<unsigned long>", scope: !852, file: !852, line: 56, type: !9, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!852 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__bit/countl.h", directory: "")
!853 = distinct !DILocation(line: 221, column: 23, scope: !827)
!854 = !{i64 0, i64 65}
!855 = !DILocation(line: 222, column: 49, scope: !827)
!856 = !DILocation(line: 222, column: 13, scope: !827)
!857 = !DILocation(line: 222, column: 67, scope: !827)
!858 = !DILocation(line: 222, column: 7, scope: !827)
!859 = !DILocation(line: 0, scope: !827)
!860 = !DILocation(line: 224, column: 3, scope: !827)
!861 = !DILocation(line: 76, column: 7, scope: !842, inlinedAt: !862)
!862 = distinct !DILocation(line: 224, column: 8, scope: !827)
!863 = !DILocation(line: 76, column: 18, scope: !842, inlinedAt: !862)
!864 = !{!865, !20, i64 8}
!865 = !{!"_ZTSNSt3__125__independent_bits_engineINS_23mersenne_twister_engineImLm32ELm624ELm397ELm31ELm2567483615ELm11ELm4294967295ELm7ELm2636928640ELm15ELm4022730752ELm18ELm1812433253EEEmEE", !320, i64 0, !20, i64 8, !20, i64 16, !20, i64 24, !20, i64 32, !20, i64 40, !20, i64 48, !20, i64 56, !20, i64 64}
!866 = !DILocation(line: 77, column: 16, scope: !842, inlinedAt: !862)
!867 = !DILocation(line: 77, column: 30, scope: !842, inlinedAt: !862)
!868 = !DILocation(line: 77, column: 36, scope: !842, inlinedAt: !862)
!869 = !DILocation(line: 77, column: 24, scope: !842, inlinedAt: !862)
!870 = !DILocation(line: 77, column: 22, scope: !842, inlinedAt: !862)
!871 = !DILocation(line: 77, column: 3, scope: !842, inlinedAt: !862)
!872 = !DILocation(line: 77, column: 9, scope: !842, inlinedAt: !862)
!873 = !{!865, !20, i64 24}
!874 = !DILocation(line: 78, column: 16, scope: !842, inlinedAt: !862)
!875 = !DILocation(line: 78, column: 3, scope: !842, inlinedAt: !862)
!876 = !DILocation(line: 78, column: 9, scope: !842, inlinedAt: !862)
!877 = !{!865, !20, i64 16}
!878 = !DILocation(line: 81, column: 18, scope: !842, inlinedAt: !862)
!879 = !DILocation(line: 81, column: 12, scope: !842, inlinedAt: !862)
!880 = !DILocation(line: 0, scope: !842, inlinedAt: !862)
!881 = !DILocation(line: 85, column: 11, scope: !842, inlinedAt: !862)
!882 = !DILocation(line: 85, column: 27, scope: !842, inlinedAt: !862)
!883 = !DILocation(line: 85, column: 19, scope: !842, inlinedAt: !862)
!884 = !DILocation(line: 85, column: 7, scope: !842, inlinedAt: !862)
!885 = !DILocation(line: 86, column: 5, scope: !842, inlinedAt: !862)
!886 = !DILocation(line: 87, column: 18, scope: !842, inlinedAt: !862)
!887 = !DILocation(line: 93, column: 23, scope: !842, inlinedAt: !862)
!888 = !DILocation(line: 87, column: 11, scope: !842, inlinedAt: !862)
!889 = !DILocation(line: 88, column: 15, scope: !842, inlinedAt: !862)
!890 = !DILocation(line: 88, column: 9, scope: !842, inlinedAt: !862)
!891 = !DILocation(line: 89, column: 30, scope: !842, inlinedAt: !862)
!892 = !DILocation(line: 89, column: 13, scope: !842, inlinedAt: !862)
!893 = !{!865, !20, i64 40}
!894 = !DILocation(line: 89, column: 7, scope: !842, inlinedAt: !862)
!895 = !DILocation(line: 91, column: 13, scope: !842, inlinedAt: !862)
!896 = !DILocation(line: 93, column: 16, scope: !842, inlinedAt: !862)
!897 = !DILocation(line: 93, column: 3, scope: !842, inlinedAt: !862)
!898 = !DILocation(line: 93, column: 9, scope: !842, inlinedAt: !862)
!899 = !{!865, !20, i64 32}
!900 = !DILocation(line: 94, column: 7, scope: !842, inlinedAt: !862)
!901 = !DILocation(line: 93, column: 11, scope: !842, inlinedAt: !862)
!902 = !DILocation(line: 98, column: 20, scope: !842, inlinedAt: !862)
!903 = !DILocation(line: 94, column: 13, scope: !842, inlinedAt: !862)
!904 = !DILocation(line: 95, column: 28, scope: !842, inlinedAt: !862)
!905 = !DILocation(line: 95, column: 18, scope: !842, inlinedAt: !862)
!906 = !DILocation(line: 95, column: 34, scope: !842, inlinedAt: !862)
!907 = !{!865, !20, i64 48}
!908 = !DILocation(line: 98, column: 14, scope: !842, inlinedAt: !862)
!909 = !DILocation(line: 98, column: 3, scope: !842, inlinedAt: !862)
!910 = !DILocation(line: 98, column: 12, scope: !842, inlinedAt: !862)
!911 = !{!865, !20, i64 56}
!912 = !DILocation(line: 99, column: 14, scope: !842, inlinedAt: !862)
!913 = !DILocation(line: 99, column: 3, scope: !842, inlinedAt: !862)
!914 = !DILocation(line: 99, column: 12, scope: !842, inlinedAt: !862)
!915 = !{!865, !20, i64 64}
!916 = !DILocation(line: 226, column: 3, scope: !827)
!917 = !DILocation(line: 67, column: 59, scope: !847, inlinedAt: !918)
!918 = distinct !DILocation(line: 227, column: 11, scope: !827)
!919 = !DILocation(line: 228, column: 16, scope: !827)
!920 = !DILocation(line: 228, column: 3, scope: !827)
!921 = distinct !{!921, !916, !922, !38}
!922 = !DILocation(line: 228, column: 23, scope: !827)
!923 = !DILocation(line: 154, column: 58, scope: !832, inlinedAt: !924)
!924 = distinct !DILocation(line: 229, column: 45, scope: !827)
!925 = !DILocation(line: 229, column: 39, scope: !827)
!926 = !DILocation(line: 230, column: 1, scope: !827)
!927 = distinct !DISubprogram(name: "__eval", scope: !157, file: !157, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!928 = !DILocation(line: 111, column: 30, scope: !927)
!929 = !DILocation(line: 111, column: 28, scope: !927)
!930 = !DILocation(line: 111, column: 3, scope: !927)
!931 = !{!865, !320, i64 0}
!932 = !DILocation(line: 737, column: 31, scope: !50, inlinedAt: !933)
!933 = distinct !DILocation(line: 114, column: 13, scope: !927)
!934 = !DILocation(line: 113, column: 5, scope: !927)
!935 = !DILocation(line: 0, scope: !927)
!936 = !DILocation(line: 122, column: 34, scope: !927)
!937 = !DILocation(line: 122, column: 32, scope: !927)
!938 = !DILocation(line: 122, column: 3, scope: !927)
!939 = !DILocation(line: 737, column: 31, scope: !50, inlinedAt: !940)
!940 = distinct !DILocation(line: 125, column: 13, scope: !927)
!941 = !DILocation(line: 737, column: 36, scope: !50, inlinedAt: !933)
!942 = !DILocation(line: 737, column: 41, scope: !50, inlinedAt: !933)
!943 = !DILocation(line: 739, column: 31, scope: !50, inlinedAt: !933)
!944 = !DILocation(line: 739, column: 42, scope: !50, inlinedAt: !933)
!945 = !DILocation(line: 739, column: 56, scope: !50, inlinedAt: !933)
!946 = !DILocation(line: 739, column: 66, scope: !50, inlinedAt: !933)
!947 = !DILocation(line: 739, column: 53, scope: !50, inlinedAt: !933)
!948 = !DILocation(line: 740, column: 36, scope: !50, inlinedAt: !933)
!949 = !DILocation(line: 740, column: 43, scope: !50, inlinedAt: !933)
!950 = !DILocation(line: 741, column: 30, scope: !50, inlinedAt: !933)
!951 = !DILocation(line: 303, column: 16, scope: !71, inlinedAt: !952)
!952 = distinct !DILocation(line: 741, column: 42, scope: !50, inlinedAt: !933)
!953 = !DILocation(line: 741, column: 40, scope: !50, inlinedAt: !933)
!954 = !DILocation(line: 741, column: 67, scope: !50, inlinedAt: !933)
!955 = !DILocation(line: 741, column: 60, scope: !50, inlinedAt: !933)
!956 = !DILocation(line: 741, column: 28, scope: !50, inlinedAt: !933)
!957 = !DILocation(line: 742, column: 35, scope: !50, inlinedAt: !933)
!958 = !DILocation(line: 742, column: 30, scope: !50, inlinedAt: !933)
!959 = !DILocation(line: 303, column: 16, scope: !80, inlinedAt: !960)
!960 = distinct !DILocation(line: 742, column: 44, scope: !50, inlinedAt: !933)
!961 = !DILocation(line: 742, column: 70, scope: !50, inlinedAt: !933)
!962 = !DILocation(line: 742, column: 41, scope: !50, inlinedAt: !933)
!963 = !DILocation(line: 743, column: 28, scope: !50, inlinedAt: !933)
!964 = !DILocation(line: 293, column: 17, scope: !86, inlinedAt: !965)
!965 = distinct !DILocation(line: 744, column: 10, scope: !50, inlinedAt: !933)
!966 = !DILocation(line: 744, column: 29, scope: !50, inlinedAt: !933)
!967 = !DILocation(line: 744, column: 7, scope: !50, inlinedAt: !933)
!968 = !DILocation(line: 293, column: 17, scope: !91, inlinedAt: !969)
!969 = distinct !DILocation(line: 745, column: 10, scope: !50, inlinedAt: !933)
!970 = !DILocation(line: 745, column: 29, scope: !50, inlinedAt: !933)
!971 = !DILocation(line: 745, column: 7, scope: !50, inlinedAt: !933)
!972 = !DILocation(line: 303, column: 16, scope: !96, inlinedAt: !973)
!973 = distinct !DILocation(line: 746, column: 16, scope: !50, inlinedAt: !933)
!974 = !DILocation(line: 746, column: 14, scope: !50, inlinedAt: !933)
!975 = !DILocation(line: 115, column: 21, scope: !927)
!976 = !DILocation(line: 115, column: 18, scope: !927)
!977 = !DILocation(line: 115, column: 5, scope: !927)
!978 = distinct !{!978, !934, !979, !38}
!979 = !DILocation(line: 115, column: 26, scope: !927)
!980 = !DILocation(line: 116, column: 9, scope: !927)
!981 = !DILocation(line: 116, column: 15, scope: !927)
!982 = !DILocation(line: 120, column: 19, scope: !927)
!983 = !DILocation(line: 120, column: 17, scope: !927)
!984 = !DILocation(line: 120, column: 10, scope: !927)
!985 = !DILocation(line: 111, column: 37, scope: !927)
!986 = distinct !{!986, !930, !987, !38}
!987 = !DILocation(line: 121, column: 3, scope: !927)
!988 = !DILocation(line: 124, column: 5, scope: !927)
!989 = !DILocation(line: 133, column: 3, scope: !927)
!990 = !DILocation(line: 737, column: 36, scope: !50, inlinedAt: !940)
!991 = !DILocation(line: 737, column: 41, scope: !50, inlinedAt: !940)
!992 = !DILocation(line: 739, column: 31, scope: !50, inlinedAt: !940)
!993 = !DILocation(line: 739, column: 42, scope: !50, inlinedAt: !940)
!994 = !DILocation(line: 739, column: 56, scope: !50, inlinedAt: !940)
!995 = !DILocation(line: 739, column: 66, scope: !50, inlinedAt: !940)
!996 = !DILocation(line: 739, column: 53, scope: !50, inlinedAt: !940)
!997 = !DILocation(line: 740, column: 36, scope: !50, inlinedAt: !940)
!998 = !DILocation(line: 740, column: 43, scope: !50, inlinedAt: !940)
!999 = !DILocation(line: 741, column: 30, scope: !50, inlinedAt: !940)
!1000 = !DILocation(line: 303, column: 16, scope: !71, inlinedAt: !1001)
!1001 = distinct !DILocation(line: 741, column: 42, scope: !50, inlinedAt: !940)
!1002 = !DILocation(line: 741, column: 40, scope: !50, inlinedAt: !940)
!1003 = !DILocation(line: 741, column: 67, scope: !50, inlinedAt: !940)
!1004 = !DILocation(line: 741, column: 60, scope: !50, inlinedAt: !940)
!1005 = !DILocation(line: 741, column: 28, scope: !50, inlinedAt: !940)
!1006 = !DILocation(line: 742, column: 35, scope: !50, inlinedAt: !940)
!1007 = !DILocation(line: 742, column: 30, scope: !50, inlinedAt: !940)
!1008 = !DILocation(line: 303, column: 16, scope: !80, inlinedAt: !1009)
!1009 = distinct !DILocation(line: 742, column: 44, scope: !50, inlinedAt: !940)
!1010 = !DILocation(line: 742, column: 70, scope: !50, inlinedAt: !940)
!1011 = !DILocation(line: 742, column: 41, scope: !50, inlinedAt: !940)
!1012 = !DILocation(line: 743, column: 28, scope: !50, inlinedAt: !940)
!1013 = !DILocation(line: 293, column: 17, scope: !86, inlinedAt: !1014)
!1014 = distinct !DILocation(line: 744, column: 10, scope: !50, inlinedAt: !940)
!1015 = !DILocation(line: 744, column: 29, scope: !50, inlinedAt: !940)
!1016 = !DILocation(line: 744, column: 7, scope: !50, inlinedAt: !940)
!1017 = !DILocation(line: 293, column: 17, scope: !91, inlinedAt: !1018)
!1018 = distinct !DILocation(line: 745, column: 10, scope: !50, inlinedAt: !940)
!1019 = !DILocation(line: 745, column: 29, scope: !50, inlinedAt: !940)
!1020 = !DILocation(line: 745, column: 7, scope: !50, inlinedAt: !940)
!1021 = !DILocation(line: 303, column: 16, scope: !96, inlinedAt: !1022)
!1022 = distinct !DILocation(line: 746, column: 16, scope: !50, inlinedAt: !940)
!1023 = !DILocation(line: 746, column: 14, scope: !50, inlinedAt: !940)
!1024 = !DILocation(line: 126, column: 21, scope: !927)
!1025 = !DILocation(line: 126, column: 18, scope: !927)
!1026 = !DILocation(line: 126, column: 5, scope: !927)
!1027 = distinct !{!1027, !988, !1028, !38}
!1028 = !DILocation(line: 126, column: 26, scope: !927)
!1029 = !DILocation(line: 127, column: 9, scope: !927)
!1030 = !DILocation(line: 127, column: 15, scope: !927)
!1031 = !DILocation(line: 131, column: 19, scope: !927)
!1032 = !DILocation(line: 131, column: 17, scope: !927)
!1033 = !DILocation(line: 131, column: 10, scope: !927)
!1034 = !DILocation(line: 122, column: 40, scope: !927)
!1035 = distinct !{!1035, !938, !1036, !38}
!1036 = !DILocation(line: 132, column: 3, scope: !927)
!1037 = distinct !DISubprogram(name: "__init", scope: !418, file: !418, line: 141, type: !9, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1038 = !DILocation(line: 601, column: 18, scope: !1039, inlinedAt: !1040)
!1039 = distinct !DISubprogram(name: "empty", scope: !316, file: !316, line: 600, type: !9, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1040 = distinct !DILocation(line: 142, column: 13, scope: !1037)
!1041 = !DILocation(line: 601, column: 36, scope: !1039, inlinedAt: !1040)
!1042 = !DILocation(line: 601, column: 27, scope: !1039, inlinedAt: !1040)
!1043 = !DILocation(line: 142, column: 7, scope: !1037)
!1044 = !DILocation(line: 595, column: 48, scope: !1045, inlinedAt: !1046)
!1045 = distinct !DISubprogram(name: "size", scope: !316, file: !316, line: 594, type: !9, scopeLine: 594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1046 = distinct !DILocation(line: 143, column: 14, scope: !1037)
!1047 = !DILocation(line: 143, column: 21, scope: !1037)
!1048 = !DILocation(line: 143, column: 9, scope: !1037)
!1049 = !DILocation(line: 32, column: 23, scope: !1050, inlinedAt: !1052)
!1050 = distinct !DISubprogram(name: "accumulate<std::__1::__wrap_iter<double *>, double>", scope: !1051, file: !1051, line: 27, type: !9, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1051 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/accumulate.h", directory: "")
!1052 = distinct !DILocation(line: 144, column: 20, scope: !1037)
!1053 = !DILocation(line: 32, column: 21, scope: !1050, inlinedAt: !1052)
!1054 = !DILocation(line: 53, column: 5, scope: !1055, inlinedAt: !1056)
!1055 = distinct !DISubprogram(name: "operator++", scope: !329, file: !329, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1056 = distinct !DILocation(line: 28, column: 29, scope: !1050, inlinedAt: !1052)
!1057 = !DILocation(line: 109, column: 21, scope: !1058, inlinedAt: !1059)
!1058 = distinct !DISubprogram(name: "operator==<double *>", scope: !329, file: !329, line: 108, type: !9, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1059 = distinct !DILocation(line: 133, column: 16, scope: !1060, inlinedAt: !1061)
!1060 = distinct !DISubprogram(name: "operator!=<double *>", scope: !329, file: !329, line: 132, type: !9, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1061 = distinct !DILocation(line: 28, column: 18, scope: !1050, inlinedAt: !1052)
!1062 = !DILocation(line: 28, column: 3, scope: !1050, inlinedAt: !1052)
!1063 = distinct !{!1063, !1062, !1064, !38}
!1064 = !DILocation(line: 32, column: 24, scope: !1050, inlinedAt: !1052)
!1065 = !DILocation(line: 121, column: 21, scope: !1066, inlinedAt: !1067)
!1066 = distinct !DISubprogram(name: "operator<<double *>", scope: !329, file: !329, line: 120, type: !9, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1067 = distinct !DILocation(line: 145, column: 79, scope: !1037)
!1068 = !DILocation(line: 145, column: 7, scope: !1037)
!1069 = !DILocation(line: 146, column: 14, scope: !1037)
!1070 = distinct !{!1070, !1068, !1071, !38, !1072, !1073}
!1071 = !DILocation(line: 146, column: 17, scope: !1037)
!1072 = !{!"llvm.loop.isvectorized", i32 1}
!1073 = !{!"llvm.loop.unroll.runtime.disable"}
!1074 = !DILocation(line: 147, column: 7, scope: !1037)
!1075 = !DILocation(line: 147, column: 38, scope: !1037)
!1076 = !DILocation(line: 727, column: 11, scope: !1077, inlinedAt: !1078)
!1077 = distinct !DISubprogram(name: "vector", scope: !316, file: !316, line: 1118, type: !9, scopeLine: 1118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1078 = distinct !DILocation(line: 147, column: 22, scope: !1037)
!1079 = !DILocation(line: 1120, column: 11, scope: !1077, inlinedAt: !1078)
!1080 = !DILocation(line: 1120, column: 7, scope: !1077, inlinedAt: !1078)
!1081 = !DILocation(line: 739, column: 13, scope: !434, inlinedAt: !1082)
!1082 = distinct !DILocation(line: 1121, column: 5, scope: !1077, inlinedAt: !1078)
!1083 = !DILocation(line: 739, column: 9, scope: !434, inlinedAt: !1082)
!1084 = !DILocation(line: 740, column: 7, scope: !434, inlinedAt: !1082)
!1085 = !DILocation(line: 125, column: 59, scope: !428, inlinedAt: !1086)
!1086 = distinct !DILocation(line: 55, column: 19, scope: !431, inlinedAt: !1087)
!1087 = distinct !DILocation(line: 741, column: 25, scope: !434, inlinedAt: !1082)
!1088 = !DILocation(line: 271, column: 10, scope: !423, inlinedAt: !1089)
!1089 = distinct !DILocation(line: 295, column: 10, scope: !426, inlinedAt: !1090)
!1090 = distinct !DILocation(line: 125, column: 32, scope: !428, inlinedAt: !1086)
!1091 = !DILocation(line: 744, column: 34, scope: !434, inlinedAt: !1082)
!1092 = !DILocation(line: 173, column: 5, scope: !1093, inlinedAt: !1094)
!1093 = distinct !DISubprogram(name: "construct<double>", scope: !429, file: !429, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1094 = distinct !DILocation(line: 296, column: 9, scope: !1095, inlinedAt: !1096)
!1095 = distinct !DISubprogram(name: "construct<double, void>", scope: !514, file: !514, line: 294, type: !9, scopeLine: 294, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1096 = distinct !DILocation(line: 1057, column: 5, scope: !1097, inlinedAt: !1098)
!1097 = distinct !DISubprogram(name: "__construct_at_end", scope: !316, file: !316, line: 1053, type: !9, scopeLine: 1053, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1098 = distinct !DILocation(line: 1122, column: 5, scope: !1077, inlinedAt: !1078)
!1099 = !DILocation(line: 1056, column: 3, scope: !1097, inlinedAt: !1098)
!1100 = !DILocation(line: 1059, column: 1, scope: !1097, inlinedAt: !1098)
!1101 = !DILocation(line: 1125, column: 1, scope: !1077, inlinedAt: !1078)
!1102 = !DILocation(line: 489, column: 18, scope: !481, inlinedAt: !1103)
!1103 = distinct !DILocation(line: 86, column: 7, scope: !1104, inlinedAt: !1106)
!1104 = distinct !DISubprogram(name: "~__exception_guard_exceptions", scope: !1105, file: !1105, line: 84, type: !9, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1105 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__utility/exception_guard.h", directory: "")
!1106 = distinct !DILocation(line: 1125, column: 1, scope: !1077, inlinedAt: !1078)
!1107 = !DILocation(line: 489, column: 27, scope: !481, inlinedAt: !1103)
!1108 = !DILocation(line: 489, column: 11, scope: !481, inlinedAt: !1103)
!1109 = !DILocation(line: 927, column: 18, scope: !500, inlinedAt: !1110)
!1110 = distinct !DILocation(line: 920, column: 5, scope: !502, inlinedAt: !1111)
!1111 = distinct !DILocation(line: 490, column: 16, scope: !481, inlinedAt: !1103)
!1112 = !DILocation(line: 280, column: 3, scope: !505, inlinedAt: !1113)
!1113 = distinct !DILocation(line: 302, column: 10, scope: !507, inlinedAt: !1114)
!1114 = distinct !DILocation(line: 317, column: 12, scope: !509, inlinedAt: !1115)
!1115 = distinct !DILocation(line: 139, column: 7, scope: !511, inlinedAt: !1116)
!1116 = distinct !DILocation(line: 289, column: 9, scope: !513, inlinedAt: !1117)
!1117 = distinct !DILocation(line: 492, column: 9, scope: !481, inlinedAt: !1103)
!1118 = !DILocation(line: 493, column: 7, scope: !481, inlinedAt: !1103)
!1119 = !DILocation(line: 1369, column: 28, scope: !1120, inlinedAt: !1121)
!1120 = distinct !DISubprogram(name: "begin", scope: !316, file: !316, line: 1368, type: !9, scopeLine: 1368, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1121 = distinct !DILocation(line: 148, column: 58, scope: !1037)
!1122 = !DILocation(line: 77, column: 10, scope: !1123, inlinedAt: !1124)
!1123 = distinct !DISubprogram(name: "operator+=", scope: !329, file: !329, line: 76, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1124 = distinct !DILocation(line: 73, column: 9, scope: !1125, inlinedAt: !1126)
!1125 = distinct !DISubprogram(name: "operator+", scope: !329, file: !329, line: 71, type: !9, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1126 = distinct !DILocation(line: 81, column: 18, scope: !1127, inlinedAt: !1128)
!1127 = distinct !DISubprogram(name: "operator-", scope: !329, file: !329, line: 80, type: !9, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1128 = distinct !DILocation(line: 148, column: 49, scope: !1037)
!1129 = !DILocation(line: 109, column: 21, scope: !1058, inlinedAt: !1130)
!1130 = distinct !DILocation(line: 133, column: 16, scope: !1060, inlinedAt: !1131)
!1131 = distinct !DILocation(line: 29, column: 15, scope: !1132, inlinedAt: !1134)
!1132 = distinct !DISubprogram(name: "partial_sum<std::__1::__wrap_iter<double *>, std::__1::__wrap_iter<double *> >", scope: !1133, file: !1133, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1133 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__numeric/partial_sum.h", directory: "")
!1134 = distinct !DILocation(line: 148, column: 7, scope: !1037)
!1135 = !DILocation(line: 29, column: 7, scope: !1132, inlinedAt: !1134)
!1136 = !DILocation(line: 30, column: 62, scope: !1132, inlinedAt: !1134)
!1137 = !DILocation(line: 31, column: 15, scope: !1132, inlinedAt: !1134)
!1138 = !DILocation(line: 53, column: 5, scope: !1055, inlinedAt: !1139)
!1139 = distinct !DILocation(line: 32, scope: !1132, inlinedAt: !1134)
!1140 = !DILocation(line: 109, column: 21, scope: !1058, inlinedAt: !1141)
!1141 = distinct !DILocation(line: 133, column: 16, scope: !1060, inlinedAt: !1142)
!1142 = distinct !DILocation(line: 32, column: 47, scope: !1132, inlinedAt: !1134)
!1143 = !DILocation(line: 32, column: 5, scope: !1132, inlinedAt: !1134)
!1144 = !DILocation(line: 36, column: 19, scope: !1132, inlinedAt: !1134)
!1145 = !DILocation(line: 36, column: 17, scope: !1132, inlinedAt: !1134)
!1146 = !DILocation(line: 38, column: 17, scope: !1132, inlinedAt: !1134)
!1147 = distinct !{!1147, !1143, !1148, !38}
!1148 = !DILocation(line: 39, column: 5, scope: !1132, inlinedAt: !1134)
!1149 = !DILocation(line: 43, column: 7, scope: !1150, inlinedAt: !1151)
!1150 = distinct !DISubprogram(name: "swap<double *>", scope: !372, file: !372, line: 40, type: !9, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1151 = distinct !DILocation(line: 1776, column: 3, scope: !1152, inlinedAt: !1153)
!1152 = distinct !DISubprogram(name: "swap", scope: !316, file: !316, line: 1765, type: !9, scopeLine: 1771, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1153 = distinct !DILocation(line: 2907, column: 7, scope: !1154, inlinedAt: !1155)
!1154 = distinct !DISubprogram(name: "swap<double, std::__1::allocator<double> >", scope: !316, file: !316, line: 2906, type: !9, scopeLine: 2906, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1155 = distinct !DILocation(line: 149, column: 7, scope: !1037)
!1156 = !DILocation(line: 43, column: 7, scope: !1150, inlinedAt: !1157)
!1157 = distinct !DILocation(line: 1777, column: 3, scope: !1152, inlinedAt: !1153)
!1158 = !DILocation(line: 913, column: 18, scope: !1159, inlinedAt: !1160)
!1159 = distinct !DISubprogram(name: "__end_cap", scope: !316, file: !316, line: 912, type: !9, scopeLine: 912, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1160 = distinct !DILocation(line: 1778, column: 19, scope: !1152, inlinedAt: !1153)
!1161 = !DILocation(line: 43, column: 7, scope: !1150, inlinedAt: !1162)
!1162 = distinct !DILocation(line: 1778, column: 3, scope: !1152, inlinedAt: !1153)
!1163 = !DILocation(line: 489, column: 27, scope: !481, inlinedAt: !1164)
!1164 = distinct !DILocation(line: 501, column: 67, scope: !483, inlinedAt: !1165)
!1165 = distinct !DILocation(line: 150, column: 5, scope: !1037)
!1166 = !DILocation(line: 489, column: 11, scope: !481, inlinedAt: !1164)
!1167 = !DILocation(line: 280, column: 3, scope: !505, inlinedAt: !1168)
!1168 = distinct !DILocation(line: 302, column: 10, scope: !507, inlinedAt: !1169)
!1169 = distinct !DILocation(line: 317, column: 12, scope: !509, inlinedAt: !1170)
!1170 = distinct !DILocation(line: 139, column: 7, scope: !511, inlinedAt: !1171)
!1171 = distinct !DILocation(line: 289, column: 9, scope: !513, inlinedAt: !1172)
!1172 = distinct !DILocation(line: 492, column: 9, scope: !481, inlinedAt: !1164)
!1173 = !DILocation(line: 493, column: 7, scope: !481, inlinedAt: !1164)
!1174 = !DILocation(line: 150, column: 5, scope: !1037)
!1175 = !DILocation(line: 53, column: 5, scope: !1055, inlinedAt: !1176)
!1176 = distinct !DILocation(line: 145, column: 86, scope: !1037)
!1177 = distinct !{!1177, !1068, !1071, !38, !1073, !1072}
!1178 = !DILocation(line: 927, column: 18, scope: !500, inlinedAt: !1179)
!1179 = distinct !DILocation(line: 920, column: 5, scope: !502, inlinedAt: !1180)
!1180 = distinct !DILocation(line: 709, column: 5, scope: !1181, inlinedAt: !1182)
!1181 = distinct !DISubprogram(name: "clear", scope: !316, file: !316, line: 707, type: !9, scopeLine: 707, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1182 = distinct !DILocation(line: 151, column: 12, scope: !1037)
!1183 = !DILocation(line: 152, column: 12, scope: !1037)
!1184 = !DILocation(line: 155, column: 1, scope: !1037)
!1185 = distinct !DISubprogram(name: "__throw_length_error", scope: !316, file: !316, line: 940, type: !9, scopeLine: 940, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1186 = !DILocation(line: 940, column: 78, scope: !1185)
!1187 = distinct !DISubprogram(name: "__throw_length_error", scope: !1188, file: !1188, line: 239, type: !9, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1188 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/stdexcept", directory: "")
!1189 = !DILocation(line: 241, column: 3, scope: !1187)
!1190 = !DILocation(line: 241, column: 9, scope: !1187)
!1191 = !DILocation(line: 245, column: 1, scope: !1187)
!1192 = distinct !DISubprogram(name: "length_error", scope: !1188, file: !1188, line: 152, type: !9, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1193 = !DILocation(line: 152, column: 66, scope: !1192)
!1194 = !DILocation(line: 152, column: 83, scope: !1192)
!1195 = !{!1196, !1196, i64 0}
!1196 = !{!"vtable pointer", !22, i64 0}
!1197 = !DILocation(line: 152, column: 84, scope: !1192)
!1198 = distinct !DISubprogram(name: "__throw_bad_array_new_length", scope: !424, file: !424, line: 172, type: !9, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1199 = !DILocation(line: 174, column: 3, scope: !1198)
!1200 = !DILocation(line: 174, column: 9, scope: !1198)
!1201 = distinct !DISubprogram(name: "shrink_to_fit", scope: !316, file: !316, line: 1431, type: !9, scopeLine: 1431, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1202 = !DILocation(line: 916, column: 18, scope: !1203, inlinedAt: !1204)
!1203 = distinct !DISubprogram(name: "__end_cap", scope: !316, file: !316, line: 915, type: !9, scopeLine: 915, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1204 = distinct !DILocation(line: 598, column: 35, scope: !1205, inlinedAt: !1206)
!1205 = distinct !DISubprogram(name: "capacity", scope: !316, file: !316, line: 597, type: !9, scopeLine: 597, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1206 = distinct !DILocation(line: 1432, column: 7, scope: !1201)
!1207 = !DILocation(line: 598, column: 35, scope: !1205, inlinedAt: !1206)
!1208 = !DILocation(line: 598, column: 55, scope: !1205, inlinedAt: !1206)
!1209 = !DILocation(line: 598, column: 47, scope: !1205, inlinedAt: !1206)
!1210 = !DILocation(line: 595, column: 41, scope: !1045, inlinedAt: !1211)
!1211 = distinct !DILocation(line: 1432, column: 20, scope: !1201)
!1212 = !DILocation(line: 595, column: 48, scope: !1045, inlinedAt: !1211)
!1213 = !DILocation(line: 1432, column: 18, scope: !1201)
!1214 = !DILocation(line: 1432, column: 7, scope: !1201)
!1215 = !DILocation(line: 340, column: 13, scope: !1216, inlinedAt: !1218)
!1216 = distinct !DISubprogram(name: "__split_buffer", scope: !1217, file: !1217, line: 338, type: !9, scopeLine: 339, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1217 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__split_buffer", directory: "")
!1218 = distinct !DILocation(line: 1437, column: 51, scope: !1201)
!1219 = !DILocation(line: 340, column: 7, scope: !1216, inlinedAt: !1218)
!1220 = !DILocation(line: 120, column: 13, scope: !428, inlinedAt: !1221)
!1221 = distinct !DILocation(line: 55, column: 19, scope: !431, inlinedAt: !1222)
!1222 = distinct !DILocation(line: 343, column: 25, scope: !1216, inlinedAt: !1218)
!1223 = !DILocation(line: 120, column: 9, scope: !428, inlinedAt: !1221)
!1224 = !DILocation(line: 121, column: 7, scope: !428, inlinedAt: !1221)
!1225 = !DILocation(line: 271, column: 10, scope: !423, inlinedAt: !1226)
!1226 = distinct !DILocation(line: 295, column: 10, scope: !426, inlinedAt: !1227)
!1227 = distinct !DILocation(line: 125, column: 32, scope: !428, inlinedAt: !1221)
!1228 = !DILocation(line: 347, column: 32, scope: !1216, inlinedAt: !1218)
!1229 = !DILocation(line: 41, column: 5, scope: !1230, inlinedAt: !1232)
!1230 = distinct !DISubprogram(name: "operator()<std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *> >", scope: !1231, file: !1231, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1231 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/move.h", directory: "")
!1232 = distinct !DILocation(line: 109, column: 19, scope: !1233, inlinedAt: !1234)
!1233 = distinct !DISubprogram(name: "__unwrap_and_dispatch<std::__1::__overload<std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial>, std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *>, 0>", scope: !452, file: !452, line: 107, type: !9, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1234 = distinct !DILocation(line: 133, column: 10, scope: !1235, inlinedAt: !1236)
!1235 = distinct !DISubprogram(name: "__dispatch_copy_or_move<std::__1::_ClassicAlgPolicy, std::__1::__move_loop<std::__1::_ClassicAlgPolicy>, std::__1::__move_trivial, std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *> >", scope: !452, file: !452, line: 131, type: !9, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1236 = distinct !DILocation(line: 112, column: 10, scope: !1237, inlinedAt: !1238)
!1237 = distinct !DISubprogram(name: "__move<std::__1::_ClassicAlgPolicy, std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *> >", scope: !1231, file: !1231, line: 111, type: !9, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1238 = distinct !DILocation(line: 122, column: 10, scope: !1239, inlinedAt: !1240)
!1239 = distinct !DISubprogram(name: "move<std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *> >", scope: !1231, file: !1231, line: 118, type: !9, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1240 = distinct !DILocation(line: 647, column: 12, scope: !1241, inlinedAt: !1242)
!1241 = distinct !DISubprogram(name: "__uninitialized_allocator_move_if_noexcept<std::__1::allocator<double>, std::__1::reverse_iterator<double *>, std::__1::reverse_iterator<double *>, double, void>", scope: !466, file: !466, line: 638, type: !9, scopeLine: 638, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1242 = distinct !DILocation(line: 990, column: 20, scope: !1243, inlinedAt: !1244)
!1243 = distinct !DISubprogram(name: "__swap_out_circular_buffer", scope: !316, file: !316, line: 987, type: !9, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1244 = distinct !DILocation(line: 1438, column: 7, scope: !1201)
!1245 = !DILocation(line: 42, column: 19, scope: !1230, inlinedAt: !1232)
!1246 = !{!1247, !1249, !1251, !1253}
!1247 = distinct !{!1247, !1248, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPdEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_: argument 0"}
!1248 = distinct !{!1248, !"_ZNKSt3__111__move_loopINS_17_ClassicAlgPolicyEEclB8ne180100INS_16reverse_iteratorIPdEES6_S6_EENS_4pairIT_T1_EES8_T0_S9_"}
!1249 = distinct !{!1249, !1250, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPdEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_: argument 0"}
!1250 = distinct !{!1250, !"_ZNSt3__121__unwrap_and_dispatchB8ne180100INS_10__overloadINS_11__move_loopINS_17_ClassicAlgPolicyEEENS_14__move_trivialEEENS_16reverse_iteratorIPdEES9_S9_TnNS_9enable_ifIXsr12__can_rewrapIT0_T1_T2_EE5valueEiE4typeELi0EEENS_4pairISB_SD_EESB_SC_SD_"}
!1251 = distinct !{!1251, !1252, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPdEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_: argument 0"}
!1252 = distinct !{!1252, !"_ZNSt3__123__dispatch_copy_or_moveB8ne180100INS_17_ClassicAlgPolicyENS_11__move_loopIS1_EENS_14__move_trivialENS_16reverse_iteratorIPdEES7_S7_EENS_4pairIT2_T4_EES9_T3_SA_"}
!1253 = distinct !{!1253, !1254, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPdEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_: argument 0"}
!1254 = distinct !{!1254, !"_ZNSt3__16__moveB8ne180100INS_17_ClassicAlgPolicyENS_16reverse_iteratorIPdEES4_S4_EENS_4pairIT0_T2_EES6_T1_S7_"}
!1255 = !DILocation(line: 42, column: 17, scope: !1230, inlinedAt: !1232)
!1256 = distinct !{!1256, !1229, !1257, !38, !1072, !1073}
!1257 = !DILocation(line: 45, column: 5, scope: !1230, inlinedAt: !1232)
!1258 = !DILocation(line: 326, column: 3, scope: !1259, inlinedAt: !1260)
!1259 = distinct !DISubprogram(name: "__destruct_at_end", scope: !1217, file: !1217, line: 325, type: !9, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1260 = distinct !DILocation(line: 184, column: 5, scope: !1261, inlinedAt: !1262)
!1261 = distinct !DISubprogram(name: "__destruct_at_end", scope: !1217, file: !1217, line: 183, type: !9, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1262 = distinct !DILocation(line: 120, column: 80, scope: !1263, inlinedAt: !1264)
!1263 = distinct !DISubprogram(name: "clear", scope: !1217, file: !1217, line: 120, type: !9, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1264 = distinct !DILocation(line: 353, column: 3, scope: !1265, inlinedAt: !1266)
!1265 = distinct !DISubprogram(name: "~__split_buffer", scope: !1217, file: !1217, line: 352, type: !9, scopeLine: 352, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1266 = distinct !DILocation(line: 1440, column: 5, scope: !1201)
!1267 = !DILocation(line: 132, column: 13, scope: !1268, inlinedAt: !1270)
!1268 = distinct !DISubprogram(name: "operator*", scope: !1269, file: !1269, line: 130, type: !9, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1269 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/reverse_iterator.h", directory: "")
!1270 = distinct !DILocation(line: 119, column: 22, scope: !1271, inlinedAt: !1272)
!1271 = distinct !DISubprogram(name: "__iter_move<std::__1::reverse_iterator<double *> &, 0>", scope: !378, file: !378, line: 116, type: !9, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1272 = distinct !DILocation(line: 42, column: 19, scope: !1230, inlinedAt: !1232)
!1273 = !DILocation(line: 132, column: 13, scope: !1268, inlinedAt: !1274)
!1274 = distinct !DILocation(line: 42, column: 7, scope: !1230, inlinedAt: !1232)
!1275 = !DILocation(line: 238, column: 21, scope: !1276, inlinedAt: !1277)
!1276 = distinct !DISubprogram(name: "operator!=<double *, double *>", scope: !1269, file: !1269, line: 231, type: !9, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1277 = distinct !DILocation(line: 41, column: 20, scope: !1230, inlinedAt: !1232)
!1278 = distinct !{!1278, !1229, !1257, !38, !1072}
!1279 = !DILocation(line: 43, column: 7, scope: !1150, inlinedAt: !1280)
!1280 = distinct !DILocation(line: 993, column: 3, scope: !1243, inlinedAt: !1244)
!1281 = !DILocation(line: 43, column: 7, scope: !1150, inlinedAt: !1282)
!1282 = distinct !DILocation(line: 994, column: 3, scope: !1243, inlinedAt: !1244)
!1283 = !DILocation(line: 43, column: 7, scope: !1150, inlinedAt: !1284)
!1284 = distinct !DILocation(line: 995, column: 3, scope: !1243, inlinedAt: !1244)
!1285 = !DILocation(line: 354, column: 7, scope: !1265, inlinedAt: !1266)
!1286 = !DILocation(line: 280, column: 3, scope: !505, inlinedAt: !1287)
!1287 = distinct !DILocation(line: 302, column: 10, scope: !507, inlinedAt: !1288)
!1288 = distinct !DILocation(line: 317, column: 12, scope: !509, inlinedAt: !1289)
!1289 = distinct !DILocation(line: 139, column: 7, scope: !511, inlinedAt: !1290)
!1290 = distinct !DILocation(line: 289, column: 9, scope: !513, inlinedAt: !1291)
!1291 = distinct !DILocation(line: 355, column: 5, scope: !1265, inlinedAt: !1266)
!1292 = !DILocation(line: 355, column: 5, scope: !1265, inlinedAt: !1266)
!1293 = !DILocation(line: 1444, column: 1, scope: !1201)
!1294 = !DILocation(line: 1440, column: 5, scope: !1201)
!1295 = !DILocation(line: 1441, column: 5, scope: !1201)
!1296 = distinct !DISubprogram(name: "operator()<std::__1::mersenne_twister_engine<unsigned long, 32UL, 624UL, 397UL, 31UL, 2567483615UL, 11UL, 4294967295UL, 7UL, 2636928640UL, 15UL, 4022730752UL, 18UL, 1812433253UL> >", scope: !418, file: !418, line: 171, type: !9, scopeLine: 171, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1297 = !DILocation(line: 1375, column: 28, scope: !1298, inlinedAt: !1299)
!1298 = distinct !DISubprogram(name: "begin", scope: !316, file: !316, line: 1374, type: !9, scopeLine: 1374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1299 = distinct !DILocation(line: 174, column: 58, scope: !1296)
!1300 = !DILocation(line: 1387, column: 28, scope: !1301, inlinedAt: !1302)
!1301 = distinct !DISubprogram(name: "end", scope: !316, file: !316, line: 1386, type: !9, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1302 = distinct !DILocation(line: 174, column: 76, scope: !1296)
!1303 = !DILocation(line: 737, column: 31, scope: !50, inlinedAt: !1304)
!1304 = distinct !DILocation(line: 41, column: 26, scope: !52, inlinedAt: !1305)
!1305 = distinct !DILocation(line: 103, column: 32, scope: !55, inlinedAt: !1306)
!1306 = distinct !DILocation(line: 73, column: 12, scope: !58, inlinedAt: !1307)
!1307 = distinct !DILocation(line: 174, column: 83, scope: !1296)
!1308 = !DILocation(line: 737, column: 36, scope: !50, inlinedAt: !1304)
!1309 = !DILocation(line: 737, column: 41, scope: !50, inlinedAt: !1304)
!1310 = !DILocation(line: 739, column: 31, scope: !50, inlinedAt: !1304)
!1311 = !DILocation(line: 739, column: 42, scope: !50, inlinedAt: !1304)
!1312 = !DILocation(line: 739, column: 56, scope: !50, inlinedAt: !1304)
!1313 = !DILocation(line: 739, column: 66, scope: !50, inlinedAt: !1304)
!1314 = !DILocation(line: 739, column: 53, scope: !50, inlinedAt: !1304)
!1315 = !DILocation(line: 740, column: 36, scope: !50, inlinedAt: !1304)
!1316 = !DILocation(line: 740, column: 43, scope: !50, inlinedAt: !1304)
!1317 = !DILocation(line: 741, column: 30, scope: !50, inlinedAt: !1304)
!1318 = !DILocation(line: 303, column: 16, scope: !71, inlinedAt: !1319)
!1319 = distinct !DILocation(line: 741, column: 42, scope: !50, inlinedAt: !1304)
!1320 = !DILocation(line: 741, column: 40, scope: !50, inlinedAt: !1304)
!1321 = !DILocation(line: 741, column: 67, scope: !50, inlinedAt: !1304)
!1322 = !DILocation(line: 741, column: 60, scope: !50, inlinedAt: !1304)
!1323 = !DILocation(line: 741, column: 28, scope: !50, inlinedAt: !1304)
!1324 = !DILocation(line: 742, column: 35, scope: !50, inlinedAt: !1304)
!1325 = !DILocation(line: 742, column: 30, scope: !50, inlinedAt: !1304)
!1326 = !DILocation(line: 303, column: 16, scope: !80, inlinedAt: !1327)
!1327 = distinct !DILocation(line: 742, column: 44, scope: !50, inlinedAt: !1304)
!1328 = !DILocation(line: 742, column: 70, scope: !50, inlinedAt: !1304)
!1329 = !DILocation(line: 742, column: 41, scope: !50, inlinedAt: !1304)
!1330 = !DILocation(line: 743, column: 28, scope: !50, inlinedAt: !1304)
!1331 = !DILocation(line: 293, column: 17, scope: !86, inlinedAt: !1332)
!1332 = distinct !DILocation(line: 744, column: 10, scope: !50, inlinedAt: !1304)
!1333 = !DILocation(line: 744, column: 29, scope: !50, inlinedAt: !1304)
!1334 = !DILocation(line: 744, column: 7, scope: !50, inlinedAt: !1304)
!1335 = !DILocation(line: 293, column: 17, scope: !91, inlinedAt: !1336)
!1336 = distinct !DILocation(line: 745, column: 10, scope: !50, inlinedAt: !1304)
!1337 = !DILocation(line: 745, column: 29, scope: !50, inlinedAt: !1304)
!1338 = !DILocation(line: 745, column: 7, scope: !50, inlinedAt: !1304)
!1339 = !DILocation(line: 303, column: 16, scope: !96, inlinedAt: !1340)
!1340 = distinct !DILocation(line: 746, column: 16, scope: !50, inlinedAt: !1304)
!1341 = !DILocation(line: 746, column: 14, scope: !50, inlinedAt: !1304)
!1342 = !DILocation(line: 41, column: 26, scope: !52, inlinedAt: !1305)
!1343 = !DILocation(line: 737, column: 36, scope: !50, inlinedAt: !1344)
!1344 = distinct !DILocation(line: 43, column: 14, scope: !52, inlinedAt: !1305)
!1345 = !DILocation(line: 737, column: 41, scope: !50, inlinedAt: !1344)
!1346 = !DILocation(line: 739, column: 31, scope: !50, inlinedAt: !1344)
!1347 = !DILocation(line: 739, column: 42, scope: !50, inlinedAt: !1344)
!1348 = !DILocation(line: 739, column: 56, scope: !50, inlinedAt: !1344)
!1349 = !DILocation(line: 739, column: 66, scope: !50, inlinedAt: !1344)
!1350 = !DILocation(line: 739, column: 53, scope: !50, inlinedAt: !1344)
!1351 = !DILocation(line: 740, column: 43, scope: !50, inlinedAt: !1344)
!1352 = !DILocation(line: 741, column: 30, scope: !50, inlinedAt: !1344)
!1353 = !DILocation(line: 303, column: 16, scope: !71, inlinedAt: !1354)
!1354 = distinct !DILocation(line: 741, column: 42, scope: !50, inlinedAt: !1344)
!1355 = !DILocation(line: 741, column: 40, scope: !50, inlinedAt: !1344)
!1356 = !DILocation(line: 741, column: 67, scope: !50, inlinedAt: !1344)
!1357 = !DILocation(line: 741, column: 60, scope: !50, inlinedAt: !1344)
!1358 = !DILocation(line: 741, column: 28, scope: !50, inlinedAt: !1344)
!1359 = !DILocation(line: 303, column: 16, scope: !80, inlinedAt: !1360)
!1360 = distinct !DILocation(line: 742, column: 44, scope: !50, inlinedAt: !1344)
!1361 = !DILocation(line: 742, column: 70, scope: !50, inlinedAt: !1344)
!1362 = !DILocation(line: 742, column: 41, scope: !50, inlinedAt: !1344)
!1363 = !DILocation(line: 743, column: 28, scope: !50, inlinedAt: !1344)
!1364 = !DILocation(line: 293, column: 17, scope: !86, inlinedAt: !1365)
!1365 = distinct !DILocation(line: 744, column: 10, scope: !50, inlinedAt: !1344)
!1366 = !DILocation(line: 744, column: 29, scope: !50, inlinedAt: !1344)
!1367 = !DILocation(line: 744, column: 7, scope: !50, inlinedAt: !1344)
!1368 = !DILocation(line: 293, column: 17, scope: !91, inlinedAt: !1369)
!1369 = distinct !DILocation(line: 745, column: 10, scope: !50, inlinedAt: !1344)
!1370 = !DILocation(line: 745, column: 29, scope: !50, inlinedAt: !1344)
!1371 = !DILocation(line: 745, column: 7, scope: !50, inlinedAt: !1344)
!1372 = !DILocation(line: 303, column: 16, scope: !96, inlinedAt: !1373)
!1373 = distinct !DILocation(line: 746, column: 16, scope: !50, inlinedAt: !1344)
!1374 = !DILocation(line: 746, column: 14, scope: !50, inlinedAt: !1344)
!1375 = !DILocation(line: 43, column: 13, scope: !52, inlinedAt: !1305)
!1376 = !DILocation(line: 43, column: 10, scope: !52, inlinedAt: !1305)
!1377 = !DILocation(line: 44, column: 15, scope: !52, inlinedAt: !1305)
!1378 = !DILocation(line: 103, column: 107, scope: !55, inlinedAt: !1306)
!1379 = !DILocation(line: 37, column: 16, scope: !1380, inlinedAt: !1382)
!1380 = distinct !DISubprogram(name: "__upper_bound<std::__1::_ClassicAlgPolicy, std::__1::__less<void, void>, std::__1::__wrap_iter<const double *>, std::__1::__wrap_iter<const double *>, double, std::__1::__identity>", scope: !1381, file: !1381, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1381 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/upper_bound.h", directory: "")
!1382 = distinct !DILocation(line: 54, column: 10, scope: !1383, inlinedAt: !1384)
!1383 = distinct !DISubprogram(name: "upper_bound<std::__1::__wrap_iter<const double *>, double, std::__1::__less<void, void> >", scope: !1381, file: !1381, line: 52, type: !9, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1384 = distinct !DILocation(line: 61, column: 10, scope: !1385, inlinedAt: !1386)
!1385 = distinct !DISubprogram(name: "upper_bound<std::__1::__wrap_iter<const double *>, double>", scope: !1381, file: !1381, line: 60, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1386 = distinct !DILocation(line: 174, column: 32, scope: !1296)
!1387 = !DILocation(line: 174, scope: !1296)
!1388 = !DILocation(line: 37, column: 3, scope: !1380, inlinedAt: !1382)
!1389 = !DILocation(line: 189, column: 21, scope: !1390, inlinedAt: !1391)
!1390 = distinct !DISubprogram(name: "operator-<const double *, const double *>", scope: !329, file: !329, line: 182, type: !9, scopeLine: 188, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1391 = distinct !DILocation(line: 41, column: 17, scope: !1392, inlinedAt: !1394)
!1392 = distinct !DISubprogram(name: "__distance<std::__1::__wrap_iter<const double *> >", scope: !1393, file: !1393, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1393 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/distance.h", directory: "")
!1394 = distinct !DILocation(line: 47, column: 10, scope: !1395, inlinedAt: !1396)
!1395 = distinct !DISubprogram(name: "distance<std::__1::__wrap_iter<const double *> >", scope: !1393, file: !1393, line: 46, type: !9, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1396 = distinct !DILocation(line: 92, column: 12, scope: !1397, inlinedAt: !1398)
!1397 = distinct !DISubprogram(name: "distance<std::__1::__wrap_iter<const double *> >", scope: !378, file: !378, line: 91, type: !9, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1398 = distinct !DILocation(line: 36, column: 16, scope: !1380, inlinedAt: !1382)
!1399 = !DILocation(line: 27, column: 85, scope: !1400, inlinedAt: !1402)
!1400 = distinct !DISubprogram(name: "__half_positive<long, 0>", scope: !1401, file: !1401, line: 26, type: !9, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1401 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/half_positive.h", directory: "")
!1402 = distinct !DILocation(line: 38, column: 23, scope: !1380, inlinedAt: !1382)
!1403 = !DILocation(line: 77, column: 10, scope: !1404, inlinedAt: !1405)
!1404 = distinct !DISubprogram(name: "operator+=", scope: !329, file: !329, line: 76, type: !9, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1405 = distinct !DILocation(line: 58, column: 7, scope: !1406, inlinedAt: !1408)
!1406 = distinct !DISubprogram(name: "__advance<std::__1::__wrap_iter<const double *> >", scope: !1407, file: !1407, line: 57, type: !9, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1407 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/advance.h", directory: "")
!1408 = distinct !DILocation(line: 71, column: 3, scope: !1409, inlinedAt: !1410)
!1409 = distinct !DISubprogram(name: "advance<std::__1::__wrap_iter<const double *>, long, long, void>", scope: !1407, file: !1407, line: 65, type: !9, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1410 = distinct !DILocation(line: 35, column: 3, scope: !1411, inlinedAt: !1413)
!1411 = distinct !DISubprogram(name: "next<std::__1::__wrap_iter<const double *>, 0>", scope: !1412, file: !1412, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1412 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__iterator/next.h", directory: "")
!1413 = distinct !DILocation(line: 149, column: 12, scope: !1414, inlinedAt: !1415)
!1414 = distinct !DISubprogram(name: "next<std::__1::__wrap_iter<const double *> &>", scope: !378, file: !378, line: 148, type: !9, scopeLine: 148, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1415 = distinct !DILocation(line: 39, column: 23, scope: !1380, inlinedAt: !1382)
!1416 = !DILocation(line: 41, column: 20, scope: !1417, inlinedAt: !1419)
!1417 = distinct !DISubprogram(name: "operator()<double, double>", scope: !1418, file: !1418, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1418 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__algorithm/comp.h", directory: "")
!1419 = distinct !DILocation(line: 344, column: 25, scope: !1420, inlinedAt: !1422)
!1420 = distinct !DISubprogram(name: "__invoke<std::__1::__less<void, void> &, const double &, const double &>", scope: !1421, file: !1421, line: 342, type: !9, scopeLine: 344, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!1421 = !DIFile(filename: "/usr/lib/llvm-18/bin/../include/c++/v1/__type_traits/invoke.h", directory: "")
!1422 = distinct !DILocation(line: 40, column: 9, scope: !1380, inlinedAt: !1382)
!1423 = !DILocation(line: 41, column: 18, scope: !1417, inlinedAt: !1419)
!1424 = !DILocation(line: 40, column: 9, scope: !1380, inlinedAt: !1382)
!1425 = distinct !{!1425, !1388, !1426, !38}
!1426 = !DILocation(line: 46, column: 3, scope: !1380, inlinedAt: !1382)
!1427 = !DILocation(line: 189, column: 21, scope: !1390, inlinedAt: !1428)
!1428 = distinct !DILocation(line: 174, column: 95, scope: !1296)
!1429 = !DILocation(line: 174, column: 32, scope: !1296)
!1430 = !DILocation(line: 174, column: 3, scope: !1296)
