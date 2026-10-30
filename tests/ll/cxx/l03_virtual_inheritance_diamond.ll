; ModuleID = 'l03_virtual_inheritance_diamond.cpp'
source_filename = "l03_virtual_inheritance_diamond.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Base = type <{ ptr, i32, [4 x i8] }>
%struct.Left = type <{ ptr, i32, [4 x i8], %struct.Base.base, [4 x i8] }>
%struct.Base.base = type <{ ptr, i32 }>
%struct.Diamond = type { %struct.Left.base, [4 x i8], %struct.Right.base, i32, %struct.Base.base, [4 x i8] }
%struct.Left.base = type <{ ptr, i32 }>
%struct.Right.base = type <{ ptr, i32 }>
%struct.Right = type <{ ptr, i32, [4 x i8], %struct.Base.base, [4 x i8] }>

$_ZNK4Left9left_onlyEv = comdat any

$_ZNK5Right10right_onlyEv = comdat any

$_ZNK7Diamond5valueEv = comdat any

$_ZN7DiamondD1Ev = comdat any

$_ZN7DiamondD0Ev = comdat any

$_ZThn16_N7DiamondD1Ev = comdat any

$_ZThn16_N7DiamondD0Ev = comdat any

$_ZTv0_n24_N7DiamondD1Ev = comdat any

$_ZTv0_n24_N7DiamondD0Ev = comdat any

$_ZTv0_n32_NK7Diamond5valueEv = comdat any

$_ZTV7Diamond = comdat any

$_ZTS4Left = comdat any

$_ZTS4Base = comdat any

$_ZTI4Base = comdat any

$_ZTI4Left = comdat any

$_ZTS5Right = comdat any

$_ZTI5Right = comdat any

$_ZTS7Diamond = comdat any

$_ZTI7Diamond = comdat any

@_ZTV7Diamond = linkonce_odr dso_local unnamed_addr constant { [7 x ptr], [6 x ptr], [7 x ptr] } { [7 x ptr] [ptr inttoptr (i64 32 to ptr), ptr null, ptr @_ZTI7Diamond, ptr @_ZNK7Diamond5valueEv, ptr @_ZNK4Left9left_onlyEv, ptr @_ZN7DiamondD1Ev, ptr @_ZN7DiamondD0Ev], [6 x ptr] [ptr inttoptr (i64 16 to ptr), ptr inttoptr (i64 -16 to ptr), ptr @_ZTI7Diamond, ptr @_ZNK5Right10right_onlyEv, ptr @_ZThn16_N7DiamondD1Ev, ptr @_ZThn16_N7DiamondD0Ev], [7 x ptr] [ptr inttoptr (i64 -32 to ptr), ptr inttoptr (i64 -32 to ptr), ptr inttoptr (i64 -32 to ptr), ptr @_ZTI7Diamond, ptr @_ZTv0_n24_N7DiamondD1Ev, ptr @_ZTv0_n24_N7DiamondD0Ev, ptr @_ZTv0_n32_NK7Diamond5valueEv] }, comdat, align 8
@_ZTVN10__cxxabiv121__vmi_class_type_infoE = external global [0 x ptr]
@_ZTS4Left = linkonce_odr dso_local constant [6 x i8] c"4Left\00", comdat, align 1
@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTS4Base = linkonce_odr dso_local constant [6 x i8] c"4Base\00", comdat, align 1
@_ZTI4Base = linkonce_odr dso_local constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTS4Base }, comdat, align 8
@_ZTI4Left = linkonce_odr dso_local constant { ptr, ptr, i32, i32, ptr, i64 } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv121__vmi_class_type_infoE, i64 2), ptr @_ZTS4Left, i32 0, i32 1, ptr @_ZTI4Base, i64 -6141 }, comdat, align 8
@_ZTS5Right = linkonce_odr dso_local constant [7 x i8] c"5Right\00", comdat, align 1
@_ZTI5Right = linkonce_odr dso_local constant { ptr, ptr, i32, i32, ptr, i64 } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv121__vmi_class_type_infoE, i64 2), ptr @_ZTS5Right, i32 0, i32 1, ptr @_ZTI4Base, i64 -6141 }, comdat, align 8
@_ZTS7Diamond = linkonce_odr dso_local constant [9 x i8] c"7Diamond\00", comdat, align 1
@_ZTI7Diamond = linkonce_odr dso_local constant { ptr, ptr, i32, i32, ptr, i64, ptr, i64 } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv121__vmi_class_type_infoE, i64 2), ptr @_ZTS7Diamond, i32 2, i32 2, ptr @_ZTI4Left, i64 2, ptr @_ZTI5Right, i64 4098 }, comdat, align 8

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z17base_id_via_rightRK5Right(ptr nocapture noundef nonnull readonly align 8 dereferenceable(12) %0) local_unnamed_addr #0 !dbg !8 {
  %2 = load ptr, ptr %0, align 8, !dbg !11, !tbaa !12
  %3 = getelementptr i8, ptr %2, i64 -24, !dbg !11
  %4 = load i64, ptr %3, align 8, !dbg !11
  %5 = getelementptr inbounds i8, ptr %0, i64 %4, !dbg !11
  %6 = getelementptr inbounds %struct.Base, ptr %5, i64 0, i32 1, !dbg !15
  %7 = load i32, ptr %6, align 8, !dbg !15, !tbaa !16
  ret i32 %7, !dbg !20
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef i32 @_Z16base_id_via_leftPK4Left(ptr nocapture noundef readonly %0) local_unnamed_addr #0 !dbg !21 {
  %2 = load ptr, ptr %0, align 8, !dbg !22, !tbaa !12
  %3 = getelementptr i8, ptr %2, i64 -24, !dbg !22
  %4 = load i64, ptr %3, align 8, !dbg !22
  %5 = getelementptr inbounds i8, ptr %0, i64 %4, !dbg !22
  %6 = getelementptr inbounds %struct.Base, ptr %5, i64 0, i32 1, !dbg !22
  %7 = load i32, ptr %6, align 8, !dbg !22, !tbaa !16
  ret i32 %7, !dbg !23
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable
define dso_local noundef ptr @_Z13right_to_baseP5Right(ptr noundef readonly %0) local_unnamed_addr #0 !dbg !24 {
  %2 = icmp eq ptr %0, null, !dbg !25
  br i1 %2, label %8, label %3, !dbg !25

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !dbg !25, !tbaa !12
  %5 = getelementptr i8, ptr %4, i64 -24, !dbg !25
  %6 = load i64, ptr %5, align 8, !dbg !25
  %7 = getelementptr inbounds i8, ptr %0, i64 %6, !dbg !25
  br label %8, !dbg !25

8:                                                ; preds = %3, %1
  %9 = phi ptr [ %7, %3 ], [ null, %1 ], !dbg !25
  ret ptr %9, !dbg !26
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z13diamond_valueRK7Diamond(ptr noundef nonnull align 8 dereferenceable(32) %0) local_unnamed_addr #1 !dbg !27 {
  %2 = load ptr, ptr %0, align 8, !dbg !28, !tbaa !12
  %3 = getelementptr i8, ptr %2, i64 -24, !dbg !28
  %4 = load i64, ptr %3, align 8, !dbg !28
  %5 = getelementptr inbounds i8, ptr %0, i64 %4, !dbg !28
  %6 = load ptr, ptr %5, align 8, !dbg !29, !tbaa !12
  %7 = getelementptr inbounds ptr, ptr %6, i64 2, !dbg !29
  %8 = load ptr, ptr %7, align 8, !dbg !29
  %9 = tail call noundef i32 %8(ptr noundef nonnull align 8 dereferenceable(12) %5), !dbg !29
  %10 = load ptr, ptr %0, align 8, !dbg !30, !tbaa !12
  %11 = getelementptr inbounds ptr, ptr %10, i64 1, !dbg !30
  %12 = load ptr, ptr %11, align 8, !dbg !30
  %13 = tail call noundef i32 %12(ptr noundef nonnull align 8 dereferenceable(12) %0), !dbg !30
  %14 = add nsw i32 %13, %9, !dbg !31
  %15 = getelementptr inbounds i8, ptr %0, i64 16, !dbg !32
  %16 = load ptr, ptr %15, align 8, !dbg !33, !tbaa !12
  %17 = load ptr, ptr %16, align 8, !dbg !33
  %18 = tail call noundef i32 %17(ptr noundef nonnull align 8 dereferenceable(12) %15), !dbg !33
  %19 = add nsw i32 %14, %18, !dbg !34
  ret i32 %19, !dbg !35
}

; Function Attrs: mustprogress uwtable
define dso_local noalias noundef nonnull ptr @_Z12make_diamondi(i32 noundef %0) local_unnamed_addr #1 personality ptr @__gxx_personality_v0 !dbg !36 {
  %2 = tail call noalias noundef nonnull dereferenceable(48) ptr @_Znwm(i64 noundef 48) #8, !dbg !37
  %3 = getelementptr inbounds i8, ptr %2, i64 32, !dbg !38
  %4 = add nsw i32 %0, 100, !dbg !41
  %5 = getelementptr inbounds i8, ptr %2, i64 40, !dbg !42
  store i32 %4, ptr %5, align 8, !dbg !42, !tbaa !16
  %6 = getelementptr inbounds %struct.Left, ptr %2, i64 0, i32 1, !dbg !45
  %7 = shl nsw i32 %0, 1, !dbg !48
  store i32 %7, ptr %6, align 8, !dbg !45, !tbaa !49
  %8 = getelementptr inbounds i8, ptr %2, i64 16, !dbg !38
  %9 = getelementptr inbounds i8, ptr %2, i64 24, !dbg !51
  %10 = mul nsw i32 %0, 3, !dbg !54
  store i32 %10, ptr %9, align 8, !dbg !51, !tbaa !55
  store ptr getelementptr inbounds ({ [7 x ptr], [6 x ptr], [7 x ptr] }, ptr @_ZTV7Diamond, i64 0, inrange i32 0, i64 3), ptr %2, align 8, !dbg !38, !tbaa !12
  store ptr getelementptr inbounds ({ [7 x ptr], [6 x ptr], [7 x ptr] }, ptr @_ZTV7Diamond, i64 0, inrange i32 2, i64 4), ptr %3, align 8, !dbg !38, !tbaa !12
  store ptr getelementptr inbounds ({ [7 x ptr], [6 x ptr], [7 x ptr] }, ptr @_ZTV7Diamond, i64 0, inrange i32 1, i64 3), ptr %8, align 8, !dbg !38, !tbaa !12
  %11 = getelementptr inbounds %struct.Diamond, ptr %2, i64 0, i32 3, !dbg !57
  store i32 %0, ptr %11, align 4, !dbg !57, !tbaa !58
  ret ptr %2, !dbg !60
}

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) local_unnamed_addr #2

declare i32 @__gxx_personality_v0(...)

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z9kill_baseP4Base(ptr noundef %0) local_unnamed_addr #4 !dbg !61 {
  %2 = icmp eq ptr %0, null, !dbg !62
  br i1 %2, label %7, label %3, !dbg !62

3:                                                ; preds = %1
  %4 = load ptr, ptr %0, align 8, !dbg !62, !tbaa !12
  %5 = getelementptr inbounds ptr, ptr %4, i64 1, !dbg !62
  %6 = load ptr, ptr %5, align 8, !dbg !62
  tail call void %6(ptr noundef nonnull align 8 dereferenceable(12) %0) #9, !dbg !62
  br label %7, !dbg !62

7:                                                ; preds = %3, %1
  ret void, !dbg !63
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef i32 @_ZNK4Left9left_onlyEv(ptr noundef nonnull align 8 dereferenceable(12) %0) unnamed_addr #4 comdat align 2 !dbg !64 {
  %2 = getelementptr inbounds %struct.Left, ptr %0, i64 0, i32 1, !dbg !65
  %3 = load i32, ptr %2, align 8, !dbg !65, !tbaa !49
  ret i32 %3, !dbg !66
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local noundef i32 @_ZNK5Right10right_onlyEv(ptr noundef nonnull align 8 dereferenceable(12) %0) unnamed_addr #4 comdat align 2 !dbg !67 {
  %2 = getelementptr inbounds %struct.Right, ptr %0, i64 0, i32 1, !dbg !68
  %3 = load i32, ptr %2, align 8, !dbg !68, !tbaa !55
  ret i32 %3, !dbg !69
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i32 @_ZNK7Diamond5valueEv(ptr noundef nonnull align 8 dereferenceable(32) %0) unnamed_addr #1 comdat align 2 !dbg !70 {
  %2 = load ptr, ptr %0, align 8, !dbg !71, !tbaa !12
  %3 = getelementptr i8, ptr %2, i64 -24, !dbg !71
  %4 = load i64, ptr %3, align 8, !dbg !71
  %5 = getelementptr inbounds i8, ptr %0, i64 %4, !dbg !71
  %6 = getelementptr inbounds %struct.Base, ptr %5, i64 0, i32 1, !dbg !74
  %7 = load i32, ptr %6, align 8, !dbg !74, !tbaa !16
  %8 = getelementptr inbounds %struct.Left, ptr %0, i64 0, i32 1, !dbg !77
  %9 = load i32, ptr %8, align 8, !dbg !77, !tbaa !49
  %10 = add nsw i32 %9, %7, !dbg !78
  %11 = getelementptr inbounds i8, ptr %0, i64 24, !dbg !79
  %12 = load i32, ptr %11, align 8, !dbg !79, !tbaa !55
  %13 = add nsw i32 %10, %12, !dbg !80
  %14 = getelementptr inbounds %struct.Diamond, ptr %0, i64 0, i32 3, !dbg !81
  %15 = load i32, ptr %14, align 4, !dbg !81, !tbaa !58
  %16 = add nsw i32 %13, %15, !dbg !82
  ret i32 %16, !dbg !83
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN7DiamondD1Ev(ptr noundef nonnull align 8 dereferenceable(32) %0) unnamed_addr #5 comdat align 2 !dbg !84 {
  ret void, !dbg !85
}

; Function Attrs: inlinehint mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN7DiamondD0Ev(ptr noundef nonnull align 8 dereferenceable(32) %0) unnamed_addr #5 comdat align 2 !dbg !86 {
  tail call void @_ZdlPv(ptr noundef nonnull %0) #10, !dbg !87
  ret void, !dbg !87
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local void @_ZThn16_N7DiamondD1Ev(ptr noundef %0) unnamed_addr #6 comdat align 2 !dbg !88 {
  ret void, !dbg !89
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local void @_ZThn16_N7DiamondD0Ev(ptr noundef %0) unnamed_addr #6 comdat align 2 !dbg !90 {
  %2 = getelementptr inbounds i8, ptr %0, i64 -16, !dbg !91
  tail call void @_ZdlPv(ptr noundef nonnull %2) #10, !dbg !92
  ret void, !dbg !91
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local void @_ZTv0_n24_N7DiamondD1Ev(ptr noundef %0) unnamed_addr #6 comdat align 2 !dbg !94 {
  ret void, !dbg !95
}

; Function Attrs: inlinehint nounwind uwtable
define linkonce_odr dso_local void @_ZTv0_n24_N7DiamondD0Ev(ptr noundef %0) unnamed_addr #6 comdat align 2 !dbg !96 {
  %2 = load ptr, ptr %0, align 8, !dbg !97
  %3 = getelementptr inbounds i8, ptr %2, i64 -24, !dbg !97
  %4 = load i64, ptr %3, align 8, !dbg !97
  %5 = getelementptr inbounds i8, ptr %0, i64 %4, !dbg !97
  tail call void @_ZdlPv(ptr noundef nonnull %5) #10, !dbg !98
  ret void, !dbg !97
}

; Function Attrs: uwtable
define linkonce_odr dso_local noundef i32 @_ZTv0_n32_NK7Diamond5valueEv(ptr noundef %0) unnamed_addr #7 comdat align 2 !dbg !100 {
  %2 = load ptr, ptr %0, align 8, !dbg !101
  %3 = getelementptr inbounds i8, ptr %2, i64 -32, !dbg !101
  %4 = load i64, ptr %3, align 8, !dbg !101
  %5 = getelementptr inbounds i8, ptr %0, i64 %4, !dbg !101
  %6 = load ptr, ptr %5, align 8, !dbg !102, !tbaa !12
  %7 = getelementptr i8, ptr %6, i64 -24, !dbg !102
  %8 = load i64, ptr %7, align 8, !dbg !102
  %9 = getelementptr inbounds i8, ptr %5, i64 %8, !dbg !102
  %10 = getelementptr inbounds %struct.Base, ptr %9, i64 0, i32 1, !dbg !105
  %11 = load i32, ptr %10, align 8, !dbg !105, !tbaa !16
  %12 = getelementptr inbounds %struct.Left, ptr %5, i64 0, i32 1, !dbg !107
  %13 = load i32, ptr %12, align 8, !dbg !107, !tbaa !49
  %14 = add nsw i32 %13, %11, !dbg !108
  %15 = getelementptr inbounds i8, ptr %5, i64 24, !dbg !109
  %16 = load i32, ptr %15, align 8, !dbg !109, !tbaa !55
  %17 = add nsw i32 %14, %16, !dbg !110
  %18 = getelementptr inbounds %struct.Diamond, ptr %5, i64 0, i32 3, !dbg !111
  %19 = load i32, ptr %18, align 4, !dbg !111, !tbaa !58
  %20 = add nsw i32 %17, %19, !dbg !112
  ret i32 %20, !dbg !101
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nobuiltin allocsize(0) "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nobuiltin nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { inlinehint mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { inlinehint nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { builtin allocsize(0) }
attributes #9 = { nounwind }
attributes #10 = { builtin nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l03_virtual_inheritance_diamond.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "base_id_via_right", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 28, column: 48, scope: !8)
!12 = !{!13, !13, i64 0}
!13 = !{!"vtable pointer", !14, i64 0}
!14 = !{!"Simple C++ TBAA"}
!15 = !DILocation(line: 28, column: 50, scope: !8)
!16 = !{!17, !18, i64 8}
!17 = !{!"_ZTS4Base", !18, i64 8}
!18 = !{!"int", !19, i64 0}
!19 = !{!"omnipotent char", !14, i64 0}
!20 = !DILocation(line: 28, column: 41, scope: !8)
!21 = distinct !DISubprogram(name: "base_id_via_left", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!22 = !DILocation(line: 29, column: 49, scope: !21)
!23 = !DILocation(line: 29, column: 39, scope: !21)
!24 = distinct !DISubprogram(name: "right_to_base", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!25 = !DILocation(line: 30, column: 40, scope: !24)
!26 = !DILocation(line: 30, column: 33, scope: !24)
!27 = distinct !DISubprogram(name: "diamond_value", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!28 = !DILocation(line: 33, column: 19, scope: !27)
!29 = !DILocation(line: 34, column: 12, scope: !27)
!30 = !DILocation(line: 34, column: 24, scope: !27)
!31 = !DILocation(line: 34, column: 20, scope: !27)
!32 = !DILocation(line: 34, column: 38, scope: !27)
!33 = !DILocation(line: 34, column: 40, scope: !27)
!34 = !DILocation(line: 34, column: 36, scope: !27)
!35 = !DILocation(line: 34, column: 3, scope: !27)
!36 = distinct !DISubprogram(name: "make_diamond", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!37 = !DILocation(line: 37, column: 39, scope: !36)
!38 = !DILocation(line: 24, column: 59, scope: !39, inlinedAt: !40)
!39 = distinct !DISubprogram(name: "Diamond", scope: !1, file: !1, line: 24, type: !9, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!40 = distinct !DILocation(line: 37, column: 43, scope: !36)
!41 = !DILocation(line: 24, column: 27, scope: !39, inlinedAt: !40)
!42 = !DILocation(line: 4, column: 26, scope: !43, inlinedAt: !44)
!43 = distinct !DISubprogram(name: "Base", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = distinct !DILocation(line: 24, column: 20, scope: !39, inlinedAt: !40)
!45 = !DILocation(line: 11, column: 26, scope: !46, inlinedAt: !47)
!46 = distinct !DISubprogram(name: "Left", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!47 = distinct !DILocation(line: 24, column: 35, scope: !39, inlinedAt: !40)
!48 = !DILocation(line: 11, column: 30, scope: !46, inlinedAt: !47)
!49 = !{!50, !18, i64 8}
!50 = !{!"_ZTS4Left", !18, i64 8}
!51 = !DILocation(line: 18, column: 27, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "Right", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = distinct !DILocation(line: 24, column: 44, scope: !39, inlinedAt: !40)
!54 = !DILocation(line: 18, column: 31, scope: !52, inlinedAt: !53)
!55 = !{!56, !18, i64 8}
!56 = !{!"_ZTS5Right", !18, i64 8}
!57 = !DILocation(line: 24, column: 54, scope: !39, inlinedAt: !40)
!58 = !{!59, !18, i64 28}
!59 = !{!"_ZTS7Diamond", !50, i64 0, !56, i64 16, !18, i64 28}
!60 = !DILocation(line: 37, column: 32, scope: !36)
!61 = distinct !DISubprogram(name: "kill_base", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!62 = !DILocation(line: 38, column: 27, scope: !61)
!63 = !DILocation(line: 38, column: 37, scope: !61)
!64 = distinct !DISubprogram(name: "left_only", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!65 = !DILocation(line: 13, column: 42, scope: !64)
!66 = !DILocation(line: 13, column: 35, scope: !64)
!67 = distinct !DISubprogram(name: "right_only", scope: !1, file: !1, line: 19, type: !9, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DILocation(line: 19, column: 43, scope: !67)
!69 = !DILocation(line: 19, column: 36, scope: !67)
!70 = distinct !DISubprogram(name: "value", scope: !1, file: !1, line: 25, type: !9, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!71 = !DILocation(line: 12, column: 45, scope: !72, inlinedAt: !73)
!72 = distinct !DISubprogram(name: "value", scope: !1, file: !1, line: 12, type: !9, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = distinct !DILocation(line: 25, column: 45, scope: !70)
!74 = !DILocation(line: 6, column: 38, scope: !75, inlinedAt: !76)
!75 = distinct !DISubprogram(name: "value", scope: !1, file: !1, line: 6, type: !9, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = distinct !DILocation(line: 12, column: 45, scope: !72, inlinedAt: !73)
!77 = !DILocation(line: 12, column: 55, scope: !72, inlinedAt: !73)
!78 = !DILocation(line: 12, column: 53, scope: !72, inlinedAt: !73)
!79 = !DILocation(line: 25, column: 55, scope: !70)
!80 = !DILocation(line: 25, column: 53, scope: !70)
!81 = !DILocation(line: 25, column: 59, scope: !70)
!82 = !DILocation(line: 25, column: 57, scope: !70)
!83 = !DILocation(line: 25, column: 32, scope: !70)
!84 = distinct !DISubprogram(name: "~Diamond", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!85 = !DILocation(line: 22, column: 8, scope: !84)
!86 = distinct !DISubprogram(name: "~Diamond", scope: !1, file: !1, line: 22, type: !9, scopeLine: 22, flags: DIFlagArtificial | DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = !DILocation(line: 22, column: 8, scope: !86)
!88 = distinct !DISubprogram(linkageName: "_ZThn16_N7DiamondD1Ev", scope: !1, file: !1, line: 22, type: !9, flags: DIFlagArtificial | DIFlagThunk, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!89 = !DILocation(line: 0, scope: !88)
!90 = distinct !DISubprogram(linkageName: "_ZThn16_N7DiamondD0Ev", scope: !1, file: !1, line: 22, type: !9, flags: DIFlagArtificial | DIFlagThunk, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!91 = !DILocation(line: 0, scope: !90)
!92 = !DILocation(line: 22, column: 8, scope: !86, inlinedAt: !93)
!93 = distinct !DILocation(line: 0, scope: !90)
!94 = distinct !DISubprogram(linkageName: "_ZTv0_n24_N7DiamondD1Ev", scope: !1, file: !1, line: 22, type: !9, flags: DIFlagArtificial | DIFlagThunk, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!95 = !DILocation(line: 0, scope: !94)
!96 = distinct !DISubprogram(linkageName: "_ZTv0_n24_N7DiamondD0Ev", scope: !1, file: !1, line: 22, type: !9, flags: DIFlagArtificial | DIFlagThunk, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!97 = !DILocation(line: 0, scope: !96)
!98 = !DILocation(line: 22, column: 8, scope: !86, inlinedAt: !99)
!99 = distinct !DILocation(line: 0, scope: !96)
!100 = distinct !DISubprogram(linkageName: "_ZTv0_n32_NK7Diamond5valueEv", scope: !1, file: !1, line: 25, type: !9, flags: DIFlagArtificial | DIFlagThunk, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!101 = !DILocation(line: 0, scope: !100)
!102 = !DILocation(line: 12, column: 45, scope: !72, inlinedAt: !103)
!103 = distinct !DILocation(line: 25, column: 45, scope: !70, inlinedAt: !104)
!104 = distinct !DILocation(line: 0, scope: !100)
!105 = !DILocation(line: 6, column: 38, scope: !75, inlinedAt: !106)
!106 = distinct !DILocation(line: 12, column: 45, scope: !72, inlinedAt: !103)
!107 = !DILocation(line: 12, column: 55, scope: !72, inlinedAt: !103)
!108 = !DILocation(line: 12, column: 53, scope: !72, inlinedAt: !103)
!109 = !DILocation(line: 25, column: 55, scope: !70, inlinedAt: !104)
!110 = !DILocation(line: 25, column: 53, scope: !70, inlinedAt: !104)
!111 = !DILocation(line: 25, column: 59, scope: !70, inlinedAt: !104)
!112 = !DILocation(line: 25, column: 57, scope: !70, inlinedAt: !104)
