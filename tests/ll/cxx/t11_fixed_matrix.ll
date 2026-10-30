; ModuleID = 't11_fixed_matrix.cpp'
source_filename = "t11_fixed_matrix.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Matrix = type { [4 x [4 x float]] }
%struct.Matrix.0 = type { [8 x [8 x double]] }
%struct.Matrix.1 = type { [16 x [16 x float]] }
%struct.Matrix.2 = type { [3 x [5 x double]] }

$_ZN6MatrixIfLm4ELm4EEclEmm = comdat any

$_ZNK6MatrixIfLm4ELm4EEclEmm = comdat any

$_ZN6MatrixIfLm4ELm4EE8identityEv = comdat any

$_ZN6MatrixIfLm4ELm4EEpLERKS0_ = comdat any

$_ZN6MatrixIfLm4ELm4EEmLEf = comdat any

$_ZNK6MatrixIfLm4ELm4EE9transposeEv = comdat any

$_ZN6MatrixIdLm8ELm8EEclEmm = comdat any

$_ZNK6MatrixIdLm8ELm8EEclEmm = comdat any

$_ZN6MatrixIdLm8ELm8EE8identityEv = comdat any

$_ZN6MatrixIdLm8ELm8EEpLERKS0_ = comdat any

$_ZN6MatrixIdLm8ELm8EEmLEd = comdat any

$_ZNK6MatrixIdLm8ELm8EE9transposeEv = comdat any

$_ZN6MatrixIfLm16ELm16EEclEmm = comdat any

$_ZNK6MatrixIfLm16ELm16EEclEmm = comdat any

$_ZN6MatrixIfLm16ELm16EE8identityEv = comdat any

$_ZN6MatrixIfLm16ELm16EEpLERKS0_ = comdat any

$_ZN6MatrixIfLm16ELm16EEmLEf = comdat any

$_ZNK6MatrixIfLm16ELm16EE9transposeEv = comdat any

$_ZmlIfLm16ELm16ELm16EE6MatrixIT_XT0_EXT2_EERKS0_IS1_XT0_EXT1_EERKS0_IS1_XT1_EXT2_EE = comdat any

$_ZmlIdLm3ELm7ELm5EE6MatrixIT_XT0_EXT2_EERKS0_IS1_XT0_EXT1_EERKS0_IS1_XT1_EXT2_EE = comdat any

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 4 dereferenceable(4) ptr @_ZN6MatrixIfLm4ELm4EEclEmm(ptr noundef nonnull align 4 dereferenceable(64) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat align 2 !dbg !8 {
  %4 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 %1, i64 %2, !dbg !11
  ret ptr %4, !dbg !12
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 4 dereferenceable(4) ptr @_ZNK6MatrixIfLm4ELm4EEclEmm(ptr noundef nonnull align 4 dereferenceable(64) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat align 2 !dbg !13 {
  %4 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 %1, i64 %2, !dbg !14
  ret ptr %4, !dbg !15
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_ZN6MatrixIfLm4ELm4EE8identityEv(ptr dead_on_unwind noalias writable sret(%struct.Matrix) align 4 %0) local_unnamed_addr #0 comdat align 2 !dbg !16 {
  %2 = getelementptr inbounds i8, ptr %0, i64 4, !dbg !17
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %2, i8 0, i64 56, i1 false), !dbg !17
  store float 1.000000e+00, ptr %0, align 4, !dbg !18, !tbaa !19
  %3 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 1, !dbg !23
  store float 1.000000e+00, ptr %3, align 4, !dbg !18, !tbaa !19
  %4 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 2, !dbg !23
  store float 1.000000e+00, ptr %4, align 4, !dbg !18, !tbaa !19
  %5 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 3, !dbg !23
  store float 1.000000e+00, ptr %5, align 4, !dbg !18, !tbaa !19
  ret void, !dbg !24
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #2

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 4 dereferenceable(64) ptr @_ZN6MatrixIfLm4ELm4EEpLERKS0_(ptr noundef nonnull align 4 dereferenceable(64) %0, ptr noundef nonnull align 4 dereferenceable(64) %1) local_unnamed_addr #0 comdat align 2 !dbg !25 {
  %3 = load float, ptr %1, align 4, !dbg !26, !tbaa !19
  %4 = load float, ptr %0, align 4, !dbg !27, !tbaa !19
  %5 = fadd float %3, %4, !dbg !27
  store float %5, ptr %0, align 4, !dbg !27, !tbaa !19
  %6 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 0, i64 1, !dbg !26
  %7 = load float, ptr %6, align 4, !dbg !26, !tbaa !19
  %8 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 0, i64 1, !dbg !28
  %9 = load float, ptr %8, align 4, !dbg !27, !tbaa !19
  %10 = fadd float %7, %9, !dbg !27
  store float %10, ptr %8, align 4, !dbg !27, !tbaa !19
  %11 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 0, i64 2, !dbg !26
  %12 = load float, ptr %11, align 4, !dbg !26, !tbaa !19
  %13 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 0, i64 2, !dbg !28
  %14 = load float, ptr %13, align 4, !dbg !27, !tbaa !19
  %15 = fadd float %12, %14, !dbg !27
  store float %15, ptr %13, align 4, !dbg !27, !tbaa !19
  %16 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 0, i64 3, !dbg !26
  %17 = load float, ptr %16, align 4, !dbg !26, !tbaa !19
  %18 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 0, i64 3, !dbg !28
  %19 = load float, ptr %18, align 4, !dbg !27, !tbaa !19
  %20 = fadd float %17, %19, !dbg !27
  store float %20, ptr %18, align 4, !dbg !27, !tbaa !19
  %21 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 0, !dbg !26
  %22 = load float, ptr %21, align 4, !dbg !26, !tbaa !19
  %23 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 0, !dbg !28
  %24 = load float, ptr %23, align 4, !dbg !27, !tbaa !19
  %25 = fadd float %22, %24, !dbg !27
  store float %25, ptr %23, align 4, !dbg !27, !tbaa !19
  %26 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 1, !dbg !26
  %27 = load float, ptr %26, align 4, !dbg !26, !tbaa !19
  %28 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 1, !dbg !28
  %29 = load float, ptr %28, align 4, !dbg !27, !tbaa !19
  %30 = fadd float %27, %29, !dbg !27
  store float %30, ptr %28, align 4, !dbg !27, !tbaa !19
  %31 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 2, !dbg !26
  %32 = load float, ptr %31, align 4, !dbg !26, !tbaa !19
  %33 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 2, !dbg !28
  %34 = load float, ptr %33, align 4, !dbg !27, !tbaa !19
  %35 = fadd float %32, %34, !dbg !27
  store float %35, ptr %33, align 4, !dbg !27, !tbaa !19
  %36 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 3, !dbg !26
  %37 = load float, ptr %36, align 4, !dbg !26, !tbaa !19
  %38 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 3, !dbg !28
  %39 = load float, ptr %38, align 4, !dbg !27, !tbaa !19
  %40 = fadd float %37, %39, !dbg !27
  store float %40, ptr %38, align 4, !dbg !27, !tbaa !19
  %41 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 0, !dbg !26
  %42 = load float, ptr %41, align 4, !dbg !26, !tbaa !19
  %43 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 0, !dbg !28
  %44 = load float, ptr %43, align 4, !dbg !27, !tbaa !19
  %45 = fadd float %42, %44, !dbg !27
  store float %45, ptr %43, align 4, !dbg !27, !tbaa !19
  %46 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 1, !dbg !26
  %47 = load float, ptr %46, align 4, !dbg !26, !tbaa !19
  %48 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 1, !dbg !28
  %49 = load float, ptr %48, align 4, !dbg !27, !tbaa !19
  %50 = fadd float %47, %49, !dbg !27
  store float %50, ptr %48, align 4, !dbg !27, !tbaa !19
  %51 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 2, !dbg !26
  %52 = load float, ptr %51, align 4, !dbg !26, !tbaa !19
  %53 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 2, !dbg !28
  %54 = load float, ptr %53, align 4, !dbg !27, !tbaa !19
  %55 = fadd float %52, %54, !dbg !27
  store float %55, ptr %53, align 4, !dbg !27, !tbaa !19
  %56 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 3, !dbg !26
  %57 = load float, ptr %56, align 4, !dbg !26, !tbaa !19
  %58 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 3, !dbg !28
  %59 = load float, ptr %58, align 4, !dbg !27, !tbaa !19
  %60 = fadd float %57, %59, !dbg !27
  store float %60, ptr %58, align 4, !dbg !27, !tbaa !19
  %61 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 0, !dbg !26
  %62 = load float, ptr %61, align 4, !dbg !26, !tbaa !19
  %63 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 0, !dbg !28
  %64 = load float, ptr %63, align 4, !dbg !27, !tbaa !19
  %65 = fadd float %62, %64, !dbg !27
  store float %65, ptr %63, align 4, !dbg !27, !tbaa !19
  %66 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 1, !dbg !26
  %67 = load float, ptr %66, align 4, !dbg !26, !tbaa !19
  %68 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 1, !dbg !28
  %69 = load float, ptr %68, align 4, !dbg !27, !tbaa !19
  %70 = fadd float %67, %69, !dbg !27
  store float %70, ptr %68, align 4, !dbg !27, !tbaa !19
  %71 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 2, !dbg !26
  %72 = load float, ptr %71, align 4, !dbg !26, !tbaa !19
  %73 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 2, !dbg !28
  %74 = load float, ptr %73, align 4, !dbg !27, !tbaa !19
  %75 = fadd float %72, %74, !dbg !27
  store float %75, ptr %73, align 4, !dbg !27, !tbaa !19
  %76 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 3, !dbg !26
  %77 = load float, ptr %76, align 4, !dbg !26, !tbaa !19
  %78 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 3, !dbg !28
  %79 = load float, ptr %78, align 4, !dbg !27, !tbaa !19
  %80 = fadd float %77, %79, !dbg !27
  store float %80, ptr %78, align 4, !dbg !27, !tbaa !19
  ret ptr %0, !dbg !29
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 4 dereferenceable(64) ptr @_ZN6MatrixIfLm4ELm4EEmLEf(ptr noundef nonnull align 4 dereferenceable(64) %0, float noundef %1) local_unnamed_addr #0 comdat align 2 !dbg !30 {
  %3 = load <8 x float>, ptr %0, align 4, !dbg !31, !tbaa !19
  %4 = insertelement <8 x float> poison, float %1, i64 0, !dbg !31
  %5 = shufflevector <8 x float> %4, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !31
  %6 = fmul <8 x float> %3, %5, !dbg !31
  store <8 x float> %6, ptr %0, align 4, !dbg !31, !tbaa !19
  %7 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 0, !dbg !32
  %8 = load <8 x float>, ptr %7, align 4, !dbg !31, !tbaa !19
  %9 = fmul <8 x float> %8, %5, !dbg !31
  store <8 x float> %9, ptr %7, align 4, !dbg !31, !tbaa !19
  ret ptr %0, !dbg !33
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_ZNK6MatrixIfLm4ELm4EE9transposeEv(ptr dead_on_unwind noalias writable sret(%struct.Matrix) align 4 %0, ptr noundef nonnull align 4 dereferenceable(64) %1) local_unnamed_addr #0 comdat align 2 !dbg !34 {
  %3 = load float, ptr %1, align 4, !dbg !35, !tbaa !19
  store float %3, ptr %0, align 4, !dbg !36, !tbaa !19
  %4 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 0, i64 1, !dbg !35
  %5 = load float, ptr %4, align 4, !dbg !35, !tbaa !19
  %6 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 0, !dbg !37
  store float %5, ptr %6, align 4, !dbg !36, !tbaa !19
  %7 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 0, i64 2, !dbg !35
  %8 = load float, ptr %7, align 4, !dbg !35, !tbaa !19
  %9 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 0, !dbg !37
  store float %8, ptr %9, align 4, !dbg !36, !tbaa !19
  %10 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 0, i64 3, !dbg !35
  %11 = load float, ptr %10, align 4, !dbg !35, !tbaa !19
  %12 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 0, !dbg !37
  store float %11, ptr %12, align 4, !dbg !36, !tbaa !19
  %13 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 0, !dbg !35
  %14 = load float, ptr %13, align 4, !dbg !35, !tbaa !19
  %15 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 0, i64 1, !dbg !37
  store float %14, ptr %15, align 4, !dbg !36, !tbaa !19
  %16 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 1, !dbg !35
  %17 = load float, ptr %16, align 4, !dbg !35, !tbaa !19
  %18 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 1, !dbg !37
  store float %17, ptr %18, align 4, !dbg !36, !tbaa !19
  %19 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 2, !dbg !35
  %20 = load float, ptr %19, align 4, !dbg !35, !tbaa !19
  %21 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 1, !dbg !37
  store float %20, ptr %21, align 4, !dbg !36, !tbaa !19
  %22 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 3, !dbg !35
  %23 = load float, ptr %22, align 4, !dbg !35, !tbaa !19
  %24 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 1, !dbg !37
  store float %23, ptr %24, align 4, !dbg !36, !tbaa !19
  %25 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 0, !dbg !35
  %26 = load float, ptr %25, align 4, !dbg !35, !tbaa !19
  %27 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 0, i64 2, !dbg !37
  store float %26, ptr %27, align 4, !dbg !36, !tbaa !19
  %28 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 1, !dbg !35
  %29 = load float, ptr %28, align 4, !dbg !35, !tbaa !19
  %30 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 2, !dbg !37
  store float %29, ptr %30, align 4, !dbg !36, !tbaa !19
  %31 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 2, !dbg !35
  %32 = load float, ptr %31, align 4, !dbg !35, !tbaa !19
  %33 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 2, !dbg !37
  store float %32, ptr %33, align 4, !dbg !36, !tbaa !19
  %34 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 3, !dbg !35
  %35 = load float, ptr %34, align 4, !dbg !35, !tbaa !19
  %36 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 2, !dbg !37
  store float %35, ptr %36, align 4, !dbg !36, !tbaa !19
  %37 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 0, !dbg !35
  %38 = load float, ptr %37, align 4, !dbg !35, !tbaa !19
  %39 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 0, i64 3, !dbg !37
  store float %38, ptr %39, align 4, !dbg !36, !tbaa !19
  %40 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 1, !dbg !35
  %41 = load float, ptr %40, align 4, !dbg !35, !tbaa !19
  %42 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 3, !dbg !37
  store float %41, ptr %42, align 4, !dbg !36, !tbaa !19
  %43 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 2, !dbg !35
  %44 = load float, ptr %43, align 4, !dbg !35, !tbaa !19
  %45 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 3, !dbg !37
  store float %44, ptr %45, align 4, !dbg !36, !tbaa !19
  %46 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 3, !dbg !35
  %47 = load float, ptr %46, align 4, !dbg !35, !tbaa !19
  %48 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 3, !dbg !37
  store float %47, ptr %48, align 4, !dbg !36, !tbaa !19
  ret void, !dbg !38
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 8 dereferenceable(8) ptr @_ZN6MatrixIdLm8ELm8EEclEmm(ptr noundef nonnull align 8 dereferenceable(512) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat align 2 !dbg !39 {
  %4 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %1, i64 %2, !dbg !40
  ret ptr %4, !dbg !41
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 8 dereferenceable(8) ptr @_ZNK6MatrixIdLm8ELm8EEclEmm(ptr noundef nonnull align 8 dereferenceable(512) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat align 2 !dbg !42 {
  %4 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %1, i64 %2, !dbg !43
  ret ptr %4, !dbg !44
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_ZN6MatrixIdLm8ELm8EE8identityEv(ptr dead_on_unwind noalias writable sret(%struct.Matrix.0) align 8 %0) local_unnamed_addr #0 comdat align 2 !dbg !45 {
  %2 = getelementptr inbounds i8, ptr %0, i64 8, !dbg !46
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(512) %2, i8 0, i64 496, i1 false), !dbg !46
  store double 1.000000e+00, ptr %0, align 8, !dbg !47, !tbaa !48
  %3 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 1, !dbg !50
  store double 1.000000e+00, ptr %3, align 8, !dbg !47, !tbaa !48
  %4 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 2, !dbg !50
  store double 1.000000e+00, ptr %4, align 8, !dbg !47, !tbaa !48
  %5 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 3, !dbg !50
  store double 1.000000e+00, ptr %5, align 8, !dbg !47, !tbaa !48
  %6 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 4, !dbg !50
  store double 1.000000e+00, ptr %6, align 8, !dbg !47, !tbaa !48
  %7 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 5, !dbg !50
  store double 1.000000e+00, ptr %7, align 8, !dbg !47, !tbaa !48
  %8 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 6, !dbg !50
  store double 1.000000e+00, ptr %8, align 8, !dbg !47, !tbaa !48
  %9 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 7, !dbg !50
  store double 1.000000e+00, ptr %9, align 8, !dbg !47, !tbaa !48
  ret void, !dbg !51
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 8 dereferenceable(512) ptr @_ZN6MatrixIdLm8ELm8EEpLERKS0_(ptr noundef nonnull align 8 dereferenceable(512) %0, ptr noundef nonnull align 8 dereferenceable(512) %1) local_unnamed_addr #0 comdat align 2 !dbg !52 {
  br label %3, !dbg !53

3:                                                ; preds = %2, %3
  %4 = phi i64 [ 0, %2 ], [ %45, %3 ]
  %5 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 %4, i64 0, !dbg !54
  %6 = load double, ptr %5, align 8, !dbg !54, !tbaa !48
  %7 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %4, i64 0, !dbg !55
  %8 = load double, ptr %7, align 8, !dbg !56, !tbaa !48
  %9 = fadd double %6, %8, !dbg !56
  store double %9, ptr %7, align 8, !dbg !56, !tbaa !48
  %10 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 %4, i64 1, !dbg !54
  %11 = load double, ptr %10, align 8, !dbg !54, !tbaa !48
  %12 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %4, i64 1, !dbg !55
  %13 = load double, ptr %12, align 8, !dbg !56, !tbaa !48
  %14 = fadd double %11, %13, !dbg !56
  store double %14, ptr %12, align 8, !dbg !56, !tbaa !48
  %15 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 %4, i64 2, !dbg !54
  %16 = load double, ptr %15, align 8, !dbg !54, !tbaa !48
  %17 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %4, i64 2, !dbg !55
  %18 = load double, ptr %17, align 8, !dbg !56, !tbaa !48
  %19 = fadd double %16, %18, !dbg !56
  store double %19, ptr %17, align 8, !dbg !56, !tbaa !48
  %20 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 %4, i64 3, !dbg !54
  %21 = load double, ptr %20, align 8, !dbg !54, !tbaa !48
  %22 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %4, i64 3, !dbg !55
  %23 = load double, ptr %22, align 8, !dbg !56, !tbaa !48
  %24 = fadd double %21, %23, !dbg !56
  store double %24, ptr %22, align 8, !dbg !56, !tbaa !48
  %25 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 %4, i64 4, !dbg !54
  %26 = load double, ptr %25, align 8, !dbg !54, !tbaa !48
  %27 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %4, i64 4, !dbg !55
  %28 = load double, ptr %27, align 8, !dbg !56, !tbaa !48
  %29 = fadd double %26, %28, !dbg !56
  store double %29, ptr %27, align 8, !dbg !56, !tbaa !48
  %30 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 %4, i64 5, !dbg !54
  %31 = load double, ptr %30, align 8, !dbg !54, !tbaa !48
  %32 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %4, i64 5, !dbg !55
  %33 = load double, ptr %32, align 8, !dbg !56, !tbaa !48
  %34 = fadd double %31, %33, !dbg !56
  store double %34, ptr %32, align 8, !dbg !56, !tbaa !48
  %35 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 %4, i64 6, !dbg !54
  %36 = load double, ptr %35, align 8, !dbg !54, !tbaa !48
  %37 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %4, i64 6, !dbg !55
  %38 = load double, ptr %37, align 8, !dbg !56, !tbaa !48
  %39 = fadd double %36, %38, !dbg !56
  store double %39, ptr %37, align 8, !dbg !56, !tbaa !48
  %40 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 %4, i64 7, !dbg !54
  %41 = load double, ptr %40, align 8, !dbg !54, !tbaa !48
  %42 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 %4, i64 7, !dbg !55
  %43 = load double, ptr %42, align 8, !dbg !56, !tbaa !48
  %44 = fadd double %41, %43, !dbg !56
  store double %44, ptr %42, align 8, !dbg !56, !tbaa !48
  %45 = add nuw nsw i64 %4, 1, !dbg !57
  %46 = icmp eq i64 %45, 8, !dbg !58
  br i1 %46, label %47, label %3, !dbg !53, !llvm.loop !59

47:                                               ; preds = %3
  ret ptr %0, !dbg !62
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 8 dereferenceable(512) ptr @_ZN6MatrixIdLm8ELm8EEmLEd(ptr noundef nonnull align 8 dereferenceable(512) %0, double noundef %1) local_unnamed_addr #0 comdat align 2 !dbg !63 {
  %3 = insertelement <4 x double> poison, double %1, i64 0, !dbg !64
  %4 = shufflevector <4 x double> %3, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !64
  %5 = load <4 x double>, ptr %0, align 8, !dbg !64, !tbaa !48
  %6 = fmul <4 x double> %5, %4, !dbg !64
  store <4 x double> %6, ptr %0, align 8, !dbg !64, !tbaa !48
  %7 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 0, i64 4, !dbg !65
  %8 = load <4 x double>, ptr %7, align 8, !dbg !64, !tbaa !48
  %9 = fmul <4 x double> %8, %4, !dbg !64
  store <4 x double> %9, ptr %7, align 8, !dbg !64, !tbaa !48
  %10 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 0, !dbg !65
  %11 = load <4 x double>, ptr %10, align 8, !dbg !64, !tbaa !48
  %12 = fmul <4 x double> %11, %4, !dbg !64
  store <4 x double> %12, ptr %10, align 8, !dbg !64, !tbaa !48
  %13 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 4, !dbg !65
  %14 = load <4 x double>, ptr %13, align 8, !dbg !64, !tbaa !48
  %15 = fmul <4 x double> %14, %4, !dbg !64
  store <4 x double> %15, ptr %13, align 8, !dbg !64, !tbaa !48
  %16 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 0, !dbg !65
  %17 = load <4 x double>, ptr %16, align 8, !dbg !64, !tbaa !48
  %18 = fmul <4 x double> %17, %4, !dbg !64
  store <4 x double> %18, ptr %16, align 8, !dbg !64, !tbaa !48
  %19 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 4, !dbg !65
  %20 = load <4 x double>, ptr %19, align 8, !dbg !64, !tbaa !48
  %21 = fmul <4 x double> %20, %4, !dbg !64
  store <4 x double> %21, ptr %19, align 8, !dbg !64, !tbaa !48
  %22 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 0, !dbg !65
  %23 = load <4 x double>, ptr %22, align 8, !dbg !64, !tbaa !48
  %24 = fmul <4 x double> %23, %4, !dbg !64
  store <4 x double> %24, ptr %22, align 8, !dbg !64, !tbaa !48
  %25 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 4, !dbg !65
  %26 = load <4 x double>, ptr %25, align 8, !dbg !64, !tbaa !48
  %27 = fmul <4 x double> %26, %4, !dbg !64
  store <4 x double> %27, ptr %25, align 8, !dbg !64, !tbaa !48
  %28 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 0, !dbg !65
  %29 = load <4 x double>, ptr %28, align 8, !dbg !64, !tbaa !48
  %30 = fmul <4 x double> %29, %4, !dbg !64
  store <4 x double> %30, ptr %28, align 8, !dbg !64, !tbaa !48
  %31 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 4, !dbg !65
  %32 = load <4 x double>, ptr %31, align 8, !dbg !64, !tbaa !48
  %33 = fmul <4 x double> %32, %4, !dbg !64
  store <4 x double> %33, ptr %31, align 8, !dbg !64, !tbaa !48
  %34 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 0, !dbg !65
  %35 = load <4 x double>, ptr %34, align 8, !dbg !64, !tbaa !48
  %36 = fmul <4 x double> %35, %4, !dbg !64
  store <4 x double> %36, ptr %34, align 8, !dbg !64, !tbaa !48
  %37 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 4, !dbg !65
  %38 = load <4 x double>, ptr %37, align 8, !dbg !64, !tbaa !48
  %39 = fmul <4 x double> %38, %4, !dbg !64
  store <4 x double> %39, ptr %37, align 8, !dbg !64, !tbaa !48
  %40 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 0, !dbg !65
  %41 = load <4 x double>, ptr %40, align 8, !dbg !64, !tbaa !48
  %42 = fmul <4 x double> %41, %4, !dbg !64
  store <4 x double> %42, ptr %40, align 8, !dbg !64, !tbaa !48
  %43 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 4, !dbg !65
  %44 = load <4 x double>, ptr %43, align 8, !dbg !64, !tbaa !48
  %45 = fmul <4 x double> %44, %4, !dbg !64
  store <4 x double> %45, ptr %43, align 8, !dbg !64, !tbaa !48
  %46 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 0, !dbg !65
  %47 = load <4 x double>, ptr %46, align 8, !dbg !64, !tbaa !48
  %48 = fmul <4 x double> %47, %4, !dbg !64
  store <4 x double> %48, ptr %46, align 8, !dbg !64, !tbaa !48
  %49 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 4, !dbg !65
  %50 = load <4 x double>, ptr %49, align 8, !dbg !64, !tbaa !48
  %51 = fmul <4 x double> %50, %4, !dbg !64
  store <4 x double> %51, ptr %49, align 8, !dbg !64, !tbaa !48
  ret ptr %0, !dbg !66
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_ZNK6MatrixIdLm8ELm8EE9transposeEv(ptr dead_on_unwind noalias writable sret(%struct.Matrix.0) align 8 %0, ptr noundef nonnull align 8 dereferenceable(512) %1) local_unnamed_addr #0 comdat align 2 !dbg !67 {
  %3 = load double, ptr %1, align 8, !dbg !68, !tbaa !48
  store double %3, ptr %0, align 8, !dbg !69, !tbaa !48
  %4 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 0, i64 1, !dbg !68
  %5 = load double, ptr %4, align 8, !dbg !68, !tbaa !48
  %6 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 0, !dbg !70
  store double %5, ptr %6, align 8, !dbg !69, !tbaa !48
  %7 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 0, i64 2, !dbg !68
  %8 = load double, ptr %7, align 8, !dbg !68, !tbaa !48
  %9 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 0, !dbg !70
  store double %8, ptr %9, align 8, !dbg !69, !tbaa !48
  %10 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 0, i64 3, !dbg !68
  %11 = load double, ptr %10, align 8, !dbg !68, !tbaa !48
  %12 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 0, !dbg !70
  store double %11, ptr %12, align 8, !dbg !69, !tbaa !48
  %13 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 0, i64 4, !dbg !68
  %14 = load double, ptr %13, align 8, !dbg !68, !tbaa !48
  %15 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 0, !dbg !70
  store double %14, ptr %15, align 8, !dbg !69, !tbaa !48
  %16 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 0, i64 5, !dbg !68
  %17 = load double, ptr %16, align 8, !dbg !68, !tbaa !48
  %18 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 0, !dbg !70
  store double %17, ptr %18, align 8, !dbg !69, !tbaa !48
  %19 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 0, i64 6, !dbg !68
  %20 = load double, ptr %19, align 8, !dbg !68, !tbaa !48
  %21 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 0, !dbg !70
  store double %20, ptr %21, align 8, !dbg !69, !tbaa !48
  %22 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 0, i64 7, !dbg !68
  %23 = load double, ptr %22, align 8, !dbg !68, !tbaa !48
  %24 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 0, !dbg !70
  store double %23, ptr %24, align 8, !dbg !69, !tbaa !48
  %25 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 1, i64 0, !dbg !68
  %26 = load double, ptr %25, align 8, !dbg !68, !tbaa !48
  %27 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 0, i64 1, !dbg !70
  store double %26, ptr %27, align 8, !dbg !69, !tbaa !48
  %28 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 1, i64 1, !dbg !68
  %29 = load double, ptr %28, align 8, !dbg !68, !tbaa !48
  %30 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 1, !dbg !70
  store double %29, ptr %30, align 8, !dbg !69, !tbaa !48
  %31 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 1, i64 2, !dbg !68
  %32 = load double, ptr %31, align 8, !dbg !68, !tbaa !48
  %33 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 1, !dbg !70
  store double %32, ptr %33, align 8, !dbg !69, !tbaa !48
  %34 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 1, i64 3, !dbg !68
  %35 = load double, ptr %34, align 8, !dbg !68, !tbaa !48
  %36 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 1, !dbg !70
  store double %35, ptr %36, align 8, !dbg !69, !tbaa !48
  %37 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 1, i64 4, !dbg !68
  %38 = load double, ptr %37, align 8, !dbg !68, !tbaa !48
  %39 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 1, !dbg !70
  store double %38, ptr %39, align 8, !dbg !69, !tbaa !48
  %40 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 1, i64 5, !dbg !68
  %41 = load double, ptr %40, align 8, !dbg !68, !tbaa !48
  %42 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 1, !dbg !70
  store double %41, ptr %42, align 8, !dbg !69, !tbaa !48
  %43 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 1, i64 6, !dbg !68
  %44 = load double, ptr %43, align 8, !dbg !68, !tbaa !48
  %45 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 1, !dbg !70
  store double %44, ptr %45, align 8, !dbg !69, !tbaa !48
  %46 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 1, i64 7, !dbg !68
  %47 = load double, ptr %46, align 8, !dbg !68, !tbaa !48
  %48 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 1, !dbg !70
  store double %47, ptr %48, align 8, !dbg !69, !tbaa !48
  %49 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 2, i64 0, !dbg !68
  %50 = load double, ptr %49, align 8, !dbg !68, !tbaa !48
  %51 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 0, i64 2, !dbg !70
  store double %50, ptr %51, align 8, !dbg !69, !tbaa !48
  %52 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 2, i64 1, !dbg !68
  %53 = load double, ptr %52, align 8, !dbg !68, !tbaa !48
  %54 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 2, !dbg !70
  store double %53, ptr %54, align 8, !dbg !69, !tbaa !48
  %55 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 2, i64 2, !dbg !68
  %56 = load double, ptr %55, align 8, !dbg !68, !tbaa !48
  %57 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 2, !dbg !70
  store double %56, ptr %57, align 8, !dbg !69, !tbaa !48
  %58 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 2, i64 3, !dbg !68
  %59 = load double, ptr %58, align 8, !dbg !68, !tbaa !48
  %60 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 2, !dbg !70
  store double %59, ptr %60, align 8, !dbg !69, !tbaa !48
  %61 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 2, i64 4, !dbg !68
  %62 = load double, ptr %61, align 8, !dbg !68, !tbaa !48
  %63 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 2, !dbg !70
  store double %62, ptr %63, align 8, !dbg !69, !tbaa !48
  %64 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 2, i64 5, !dbg !68
  %65 = load double, ptr %64, align 8, !dbg !68, !tbaa !48
  %66 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 2, !dbg !70
  store double %65, ptr %66, align 8, !dbg !69, !tbaa !48
  %67 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 2, i64 6, !dbg !68
  %68 = load double, ptr %67, align 8, !dbg !68, !tbaa !48
  %69 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 2, !dbg !70
  store double %68, ptr %69, align 8, !dbg !69, !tbaa !48
  %70 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 2, i64 7, !dbg !68
  %71 = load double, ptr %70, align 8, !dbg !68, !tbaa !48
  %72 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 2, !dbg !70
  store double %71, ptr %72, align 8, !dbg !69, !tbaa !48
  %73 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 3, i64 0, !dbg !68
  %74 = load double, ptr %73, align 8, !dbg !68, !tbaa !48
  %75 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 0, i64 3, !dbg !70
  store double %74, ptr %75, align 8, !dbg !69, !tbaa !48
  %76 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 3, i64 1, !dbg !68
  %77 = load double, ptr %76, align 8, !dbg !68, !tbaa !48
  %78 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 3, !dbg !70
  store double %77, ptr %78, align 8, !dbg !69, !tbaa !48
  %79 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 3, i64 2, !dbg !68
  %80 = load double, ptr %79, align 8, !dbg !68, !tbaa !48
  %81 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 3, !dbg !70
  store double %80, ptr %81, align 8, !dbg !69, !tbaa !48
  %82 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 3, i64 3, !dbg !68
  %83 = load double, ptr %82, align 8, !dbg !68, !tbaa !48
  %84 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 3, !dbg !70
  store double %83, ptr %84, align 8, !dbg !69, !tbaa !48
  %85 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 3, i64 4, !dbg !68
  %86 = load double, ptr %85, align 8, !dbg !68, !tbaa !48
  %87 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 3, !dbg !70
  store double %86, ptr %87, align 8, !dbg !69, !tbaa !48
  %88 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 3, i64 5, !dbg !68
  %89 = load double, ptr %88, align 8, !dbg !68, !tbaa !48
  %90 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 3, !dbg !70
  store double %89, ptr %90, align 8, !dbg !69, !tbaa !48
  %91 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 3, i64 6, !dbg !68
  %92 = load double, ptr %91, align 8, !dbg !68, !tbaa !48
  %93 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 3, !dbg !70
  store double %92, ptr %93, align 8, !dbg !69, !tbaa !48
  %94 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 3, i64 7, !dbg !68
  %95 = load double, ptr %94, align 8, !dbg !68, !tbaa !48
  %96 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 3, !dbg !70
  store double %95, ptr %96, align 8, !dbg !69, !tbaa !48
  %97 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 4, i64 0, !dbg !68
  %98 = load double, ptr %97, align 8, !dbg !68, !tbaa !48
  %99 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 0, i64 4, !dbg !70
  store double %98, ptr %99, align 8, !dbg !69, !tbaa !48
  %100 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 4, i64 1, !dbg !68
  %101 = load double, ptr %100, align 8, !dbg !68, !tbaa !48
  %102 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 4, !dbg !70
  store double %101, ptr %102, align 8, !dbg !69, !tbaa !48
  %103 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 4, i64 2, !dbg !68
  %104 = load double, ptr %103, align 8, !dbg !68, !tbaa !48
  %105 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 4, !dbg !70
  store double %104, ptr %105, align 8, !dbg !69, !tbaa !48
  %106 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 4, i64 3, !dbg !68
  %107 = load double, ptr %106, align 8, !dbg !68, !tbaa !48
  %108 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 4, !dbg !70
  store double %107, ptr %108, align 8, !dbg !69, !tbaa !48
  %109 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 4, i64 4, !dbg !68
  %110 = load double, ptr %109, align 8, !dbg !68, !tbaa !48
  %111 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 4, !dbg !70
  store double %110, ptr %111, align 8, !dbg !69, !tbaa !48
  %112 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 4, i64 5, !dbg !68
  %113 = load double, ptr %112, align 8, !dbg !68, !tbaa !48
  %114 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 4, !dbg !70
  store double %113, ptr %114, align 8, !dbg !69, !tbaa !48
  %115 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 4, i64 6, !dbg !68
  %116 = load double, ptr %115, align 8, !dbg !68, !tbaa !48
  %117 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 4, !dbg !70
  store double %116, ptr %117, align 8, !dbg !69, !tbaa !48
  %118 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 4, i64 7, !dbg !68
  %119 = load double, ptr %118, align 8, !dbg !68, !tbaa !48
  %120 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 4, !dbg !70
  store double %119, ptr %120, align 8, !dbg !69, !tbaa !48
  %121 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 5, i64 0, !dbg !68
  %122 = load double, ptr %121, align 8, !dbg !68, !tbaa !48
  %123 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 0, i64 5, !dbg !70
  store double %122, ptr %123, align 8, !dbg !69, !tbaa !48
  %124 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 5, i64 1, !dbg !68
  %125 = load double, ptr %124, align 8, !dbg !68, !tbaa !48
  %126 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 5, !dbg !70
  store double %125, ptr %126, align 8, !dbg !69, !tbaa !48
  %127 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 5, i64 2, !dbg !68
  %128 = load double, ptr %127, align 8, !dbg !68, !tbaa !48
  %129 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 5, !dbg !70
  store double %128, ptr %129, align 8, !dbg !69, !tbaa !48
  %130 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 5, i64 3, !dbg !68
  %131 = load double, ptr %130, align 8, !dbg !68, !tbaa !48
  %132 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 5, !dbg !70
  store double %131, ptr %132, align 8, !dbg !69, !tbaa !48
  %133 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 5, i64 4, !dbg !68
  %134 = load double, ptr %133, align 8, !dbg !68, !tbaa !48
  %135 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 5, !dbg !70
  store double %134, ptr %135, align 8, !dbg !69, !tbaa !48
  %136 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 5, i64 5, !dbg !68
  %137 = load double, ptr %136, align 8, !dbg !68, !tbaa !48
  %138 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 5, !dbg !70
  store double %137, ptr %138, align 8, !dbg !69, !tbaa !48
  %139 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 5, i64 6, !dbg !68
  %140 = load double, ptr %139, align 8, !dbg !68, !tbaa !48
  %141 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 5, !dbg !70
  store double %140, ptr %141, align 8, !dbg !69, !tbaa !48
  %142 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 5, i64 7, !dbg !68
  %143 = load double, ptr %142, align 8, !dbg !68, !tbaa !48
  %144 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 5, !dbg !70
  store double %143, ptr %144, align 8, !dbg !69, !tbaa !48
  %145 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 6, i64 0, !dbg !68
  %146 = load double, ptr %145, align 8, !dbg !68, !tbaa !48
  %147 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 0, i64 6, !dbg !70
  store double %146, ptr %147, align 8, !dbg !69, !tbaa !48
  %148 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 6, i64 1, !dbg !68
  %149 = load double, ptr %148, align 8, !dbg !68, !tbaa !48
  %150 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 6, !dbg !70
  store double %149, ptr %150, align 8, !dbg !69, !tbaa !48
  %151 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 6, i64 2, !dbg !68
  %152 = load double, ptr %151, align 8, !dbg !68, !tbaa !48
  %153 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 6, !dbg !70
  store double %152, ptr %153, align 8, !dbg !69, !tbaa !48
  %154 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 6, i64 3, !dbg !68
  %155 = load double, ptr %154, align 8, !dbg !68, !tbaa !48
  %156 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 6, !dbg !70
  store double %155, ptr %156, align 8, !dbg !69, !tbaa !48
  %157 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 6, i64 4, !dbg !68
  %158 = load double, ptr %157, align 8, !dbg !68, !tbaa !48
  %159 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 6, !dbg !70
  store double %158, ptr %159, align 8, !dbg !69, !tbaa !48
  %160 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 6, i64 5, !dbg !68
  %161 = load double, ptr %160, align 8, !dbg !68, !tbaa !48
  %162 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 6, !dbg !70
  store double %161, ptr %162, align 8, !dbg !69, !tbaa !48
  %163 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 6, i64 6, !dbg !68
  %164 = load double, ptr %163, align 8, !dbg !68, !tbaa !48
  %165 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 6, !dbg !70
  store double %164, ptr %165, align 8, !dbg !69, !tbaa !48
  %166 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 6, i64 7, !dbg !68
  %167 = load double, ptr %166, align 8, !dbg !68, !tbaa !48
  %168 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 6, !dbg !70
  store double %167, ptr %168, align 8, !dbg !69, !tbaa !48
  %169 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 7, i64 0, !dbg !68
  %170 = load double, ptr %169, align 8, !dbg !68, !tbaa !48
  %171 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 0, i64 7, !dbg !70
  store double %170, ptr %171, align 8, !dbg !69, !tbaa !48
  %172 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 7, i64 1, !dbg !68
  %173 = load double, ptr %172, align 8, !dbg !68, !tbaa !48
  %174 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 1, i64 7, !dbg !70
  store double %173, ptr %174, align 8, !dbg !69, !tbaa !48
  %175 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 7, i64 2, !dbg !68
  %176 = load double, ptr %175, align 8, !dbg !68, !tbaa !48
  %177 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 2, i64 7, !dbg !70
  store double %176, ptr %177, align 8, !dbg !69, !tbaa !48
  %178 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 7, i64 3, !dbg !68
  %179 = load double, ptr %178, align 8, !dbg !68, !tbaa !48
  %180 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 3, i64 7, !dbg !70
  store double %179, ptr %180, align 8, !dbg !69, !tbaa !48
  %181 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 7, i64 4, !dbg !68
  %182 = load double, ptr %181, align 8, !dbg !68, !tbaa !48
  %183 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 4, i64 7, !dbg !70
  store double %182, ptr %183, align 8, !dbg !69, !tbaa !48
  %184 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 7, i64 5, !dbg !68
  %185 = load double, ptr %184, align 8, !dbg !68, !tbaa !48
  %186 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 5, i64 7, !dbg !70
  store double %185, ptr %186, align 8, !dbg !69, !tbaa !48
  %187 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 7, i64 6, !dbg !68
  %188 = load double, ptr %187, align 8, !dbg !68, !tbaa !48
  %189 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 6, i64 7, !dbg !70
  store double %188, ptr %189, align 8, !dbg !69, !tbaa !48
  %190 = getelementptr inbounds [8 x [8 x double]], ptr %1, i64 0, i64 7, i64 7, !dbg !68
  %191 = load double, ptr %190, align 8, !dbg !68, !tbaa !48
  %192 = getelementptr inbounds [8 x [8 x double]], ptr %0, i64 0, i64 7, i64 7, !dbg !70
  store double %191, ptr %192, align 8, !dbg !69, !tbaa !48
  ret void, !dbg !71
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 4 dereferenceable(4) ptr @_ZN6MatrixIfLm16ELm16EEclEmm(ptr noundef nonnull align 4 dereferenceable(1024) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat align 2 !dbg !72 {
  %4 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %1, i64 %2, !dbg !73
  ret ptr %4, !dbg !74
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 4 dereferenceable(4) ptr @_ZNK6MatrixIfLm16ELm16EEclEmm(ptr noundef nonnull align 4 dereferenceable(1024) %0, i64 noundef %1, i64 noundef %2) local_unnamed_addr #0 comdat align 2 !dbg !75 {
  %4 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %1, i64 %2, !dbg !76
  ret ptr %4, !dbg !77
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_ZN6MatrixIfLm16ELm16EE8identityEv(ptr dead_on_unwind noalias writable sret(%struct.Matrix.1) align 4 %0) local_unnamed_addr #0 comdat align 2 !dbg !78 {
  %2 = getelementptr inbounds i8, ptr %0, i64 4, !dbg !79
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1024) %2, i8 0, i64 1016, i1 false), !dbg !79
  store float 1.000000e+00, ptr %0, align 4, !dbg !80, !tbaa !19
  %3 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 1, i64 1, !dbg !81
  store float 1.000000e+00, ptr %3, align 4, !dbg !80, !tbaa !19
  %4 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 2, i64 2, !dbg !81
  store float 1.000000e+00, ptr %4, align 4, !dbg !80, !tbaa !19
  %5 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 3, i64 3, !dbg !81
  store float 1.000000e+00, ptr %5, align 4, !dbg !80, !tbaa !19
  %6 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 4, i64 4, !dbg !81
  store float 1.000000e+00, ptr %6, align 4, !dbg !80, !tbaa !19
  %7 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 5, i64 5, !dbg !81
  store float 1.000000e+00, ptr %7, align 4, !dbg !80, !tbaa !19
  %8 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 6, i64 6, !dbg !81
  store float 1.000000e+00, ptr %8, align 4, !dbg !80, !tbaa !19
  %9 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 7, i64 7, !dbg !81
  store float 1.000000e+00, ptr %9, align 4, !dbg !80, !tbaa !19
  %10 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 8, i64 8, !dbg !81
  store float 1.000000e+00, ptr %10, align 4, !dbg !80, !tbaa !19
  %11 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 9, i64 9, !dbg !81
  store float 1.000000e+00, ptr %11, align 4, !dbg !80, !tbaa !19
  %12 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 10, i64 10, !dbg !81
  store float 1.000000e+00, ptr %12, align 4, !dbg !80, !tbaa !19
  %13 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 11, i64 11, !dbg !81
  store float 1.000000e+00, ptr %13, align 4, !dbg !80, !tbaa !19
  %14 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 12, i64 12, !dbg !81
  store float 1.000000e+00, ptr %14, align 4, !dbg !80, !tbaa !19
  %15 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 13, i64 13, !dbg !81
  store float 1.000000e+00, ptr %15, align 4, !dbg !80, !tbaa !19
  %16 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 14, i64 14, !dbg !81
  store float 1.000000e+00, ptr %16, align 4, !dbg !80, !tbaa !19
  %17 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 15, i64 15, !dbg !81
  store float 1.000000e+00, ptr %17, align 4, !dbg !80, !tbaa !19
  ret void, !dbg !82
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 4 dereferenceable(1024) ptr @_ZN6MatrixIfLm16ELm16EEpLERKS0_(ptr noundef nonnull align 4 dereferenceable(1024) %0, ptr noundef nonnull align 4 dereferenceable(1024) %1) local_unnamed_addr #0 comdat align 2 !dbg !83 {
  br label %3, !dbg !84

3:                                                ; preds = %2, %3
  %4 = phi i64 [ 0, %2 ], [ %85, %3 ]
  %5 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 0, !dbg !85
  %6 = load float, ptr %5, align 4, !dbg !85, !tbaa !19
  %7 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 0, !dbg !86
  %8 = load float, ptr %7, align 4, !dbg !87, !tbaa !19
  %9 = fadd float %6, %8, !dbg !87
  store float %9, ptr %7, align 4, !dbg !87, !tbaa !19
  %10 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 1, !dbg !85
  %11 = load float, ptr %10, align 4, !dbg !85, !tbaa !19
  %12 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 1, !dbg !86
  %13 = load float, ptr %12, align 4, !dbg !87, !tbaa !19
  %14 = fadd float %11, %13, !dbg !87
  store float %14, ptr %12, align 4, !dbg !87, !tbaa !19
  %15 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 2, !dbg !85
  %16 = load float, ptr %15, align 4, !dbg !85, !tbaa !19
  %17 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 2, !dbg !86
  %18 = load float, ptr %17, align 4, !dbg !87, !tbaa !19
  %19 = fadd float %16, %18, !dbg !87
  store float %19, ptr %17, align 4, !dbg !87, !tbaa !19
  %20 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 3, !dbg !85
  %21 = load float, ptr %20, align 4, !dbg !85, !tbaa !19
  %22 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 3, !dbg !86
  %23 = load float, ptr %22, align 4, !dbg !87, !tbaa !19
  %24 = fadd float %21, %23, !dbg !87
  store float %24, ptr %22, align 4, !dbg !87, !tbaa !19
  %25 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 4, !dbg !85
  %26 = load float, ptr %25, align 4, !dbg !85, !tbaa !19
  %27 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 4, !dbg !86
  %28 = load float, ptr %27, align 4, !dbg !87, !tbaa !19
  %29 = fadd float %26, %28, !dbg !87
  store float %29, ptr %27, align 4, !dbg !87, !tbaa !19
  %30 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 5, !dbg !85
  %31 = load float, ptr %30, align 4, !dbg !85, !tbaa !19
  %32 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 5, !dbg !86
  %33 = load float, ptr %32, align 4, !dbg !87, !tbaa !19
  %34 = fadd float %31, %33, !dbg !87
  store float %34, ptr %32, align 4, !dbg !87, !tbaa !19
  %35 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 6, !dbg !85
  %36 = load float, ptr %35, align 4, !dbg !85, !tbaa !19
  %37 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 6, !dbg !86
  %38 = load float, ptr %37, align 4, !dbg !87, !tbaa !19
  %39 = fadd float %36, %38, !dbg !87
  store float %39, ptr %37, align 4, !dbg !87, !tbaa !19
  %40 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 7, !dbg !85
  %41 = load float, ptr %40, align 4, !dbg !85, !tbaa !19
  %42 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 7, !dbg !86
  %43 = load float, ptr %42, align 4, !dbg !87, !tbaa !19
  %44 = fadd float %41, %43, !dbg !87
  store float %44, ptr %42, align 4, !dbg !87, !tbaa !19
  %45 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 8, !dbg !85
  %46 = load float, ptr %45, align 4, !dbg !85, !tbaa !19
  %47 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 8, !dbg !86
  %48 = load float, ptr %47, align 4, !dbg !87, !tbaa !19
  %49 = fadd float %46, %48, !dbg !87
  store float %49, ptr %47, align 4, !dbg !87, !tbaa !19
  %50 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 9, !dbg !85
  %51 = load float, ptr %50, align 4, !dbg !85, !tbaa !19
  %52 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 9, !dbg !86
  %53 = load float, ptr %52, align 4, !dbg !87, !tbaa !19
  %54 = fadd float %51, %53, !dbg !87
  store float %54, ptr %52, align 4, !dbg !87, !tbaa !19
  %55 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 10, !dbg !85
  %56 = load float, ptr %55, align 4, !dbg !85, !tbaa !19
  %57 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 10, !dbg !86
  %58 = load float, ptr %57, align 4, !dbg !87, !tbaa !19
  %59 = fadd float %56, %58, !dbg !87
  store float %59, ptr %57, align 4, !dbg !87, !tbaa !19
  %60 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 11, !dbg !85
  %61 = load float, ptr %60, align 4, !dbg !85, !tbaa !19
  %62 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 11, !dbg !86
  %63 = load float, ptr %62, align 4, !dbg !87, !tbaa !19
  %64 = fadd float %61, %63, !dbg !87
  store float %64, ptr %62, align 4, !dbg !87, !tbaa !19
  %65 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 12, !dbg !85
  %66 = load float, ptr %65, align 4, !dbg !85, !tbaa !19
  %67 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 12, !dbg !86
  %68 = load float, ptr %67, align 4, !dbg !87, !tbaa !19
  %69 = fadd float %66, %68, !dbg !87
  store float %69, ptr %67, align 4, !dbg !87, !tbaa !19
  %70 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 13, !dbg !85
  %71 = load float, ptr %70, align 4, !dbg !85, !tbaa !19
  %72 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 13, !dbg !86
  %73 = load float, ptr %72, align 4, !dbg !87, !tbaa !19
  %74 = fadd float %71, %73, !dbg !87
  store float %74, ptr %72, align 4, !dbg !87, !tbaa !19
  %75 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 14, !dbg !85
  %76 = load float, ptr %75, align 4, !dbg !85, !tbaa !19
  %77 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 14, !dbg !86
  %78 = load float, ptr %77, align 4, !dbg !87, !tbaa !19
  %79 = fadd float %76, %78, !dbg !87
  store float %79, ptr %77, align 4, !dbg !87, !tbaa !19
  %80 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %4, i64 15, !dbg !85
  %81 = load float, ptr %80, align 4, !dbg !85, !tbaa !19
  %82 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %4, i64 15, !dbg !86
  %83 = load float, ptr %82, align 4, !dbg !87, !tbaa !19
  %84 = fadd float %81, %83, !dbg !87
  store float %84, ptr %82, align 4, !dbg !87, !tbaa !19
  %85 = add nuw nsw i64 %4, 1, !dbg !88
  %86 = icmp eq i64 %85, 16, !dbg !89
  br i1 %86, label %87, label %3, !dbg !84, !llvm.loop !90

87:                                               ; preds = %3
  ret ptr %0, !dbg !92
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local noundef nonnull align 4 dereferenceable(1024) ptr @_ZN6MatrixIfLm16ELm16EEmLEf(ptr noundef nonnull align 4 dereferenceable(1024) %0, float noundef %1) local_unnamed_addr #0 comdat align 2 !dbg !93 {
  %3 = insertelement <8 x float> poison, float %1, i64 0, !dbg !94
  %4 = shufflevector <8 x float> %3, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !94
  %5 = load <8 x float>, ptr %0, align 4, !dbg !94, !tbaa !19
  %6 = fmul <8 x float> %5, %4, !dbg !94
  store <8 x float> %6, ptr %0, align 4, !dbg !94, !tbaa !19
  %7 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 0, i64 8, !dbg !95
  %8 = load <8 x float>, ptr %7, align 4, !dbg !94, !tbaa !19
  %9 = fmul <8 x float> %8, %4, !dbg !94
  store <8 x float> %9, ptr %7, align 4, !dbg !94, !tbaa !19
  %10 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 1, i64 0, !dbg !95
  %11 = load <8 x float>, ptr %10, align 4, !dbg !94, !tbaa !19
  %12 = fmul <8 x float> %11, %4, !dbg !94
  store <8 x float> %12, ptr %10, align 4, !dbg !94, !tbaa !19
  %13 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 1, i64 8, !dbg !95
  %14 = load <8 x float>, ptr %13, align 4, !dbg !94, !tbaa !19
  %15 = fmul <8 x float> %14, %4, !dbg !94
  store <8 x float> %15, ptr %13, align 4, !dbg !94, !tbaa !19
  %16 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 2, i64 0, !dbg !95
  %17 = load <8 x float>, ptr %16, align 4, !dbg !94, !tbaa !19
  %18 = fmul <8 x float> %17, %4, !dbg !94
  store <8 x float> %18, ptr %16, align 4, !dbg !94, !tbaa !19
  %19 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 2, i64 8, !dbg !95
  %20 = load <8 x float>, ptr %19, align 4, !dbg !94, !tbaa !19
  %21 = fmul <8 x float> %20, %4, !dbg !94
  store <8 x float> %21, ptr %19, align 4, !dbg !94, !tbaa !19
  %22 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 3, i64 0, !dbg !95
  %23 = load <8 x float>, ptr %22, align 4, !dbg !94, !tbaa !19
  %24 = fmul <8 x float> %23, %4, !dbg !94
  store <8 x float> %24, ptr %22, align 4, !dbg !94, !tbaa !19
  %25 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 3, i64 8, !dbg !95
  %26 = load <8 x float>, ptr %25, align 4, !dbg !94, !tbaa !19
  %27 = fmul <8 x float> %26, %4, !dbg !94
  store <8 x float> %27, ptr %25, align 4, !dbg !94, !tbaa !19
  %28 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 4, i64 0, !dbg !95
  %29 = load <8 x float>, ptr %28, align 4, !dbg !94, !tbaa !19
  %30 = fmul <8 x float> %29, %4, !dbg !94
  store <8 x float> %30, ptr %28, align 4, !dbg !94, !tbaa !19
  %31 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 4, i64 8, !dbg !95
  %32 = load <8 x float>, ptr %31, align 4, !dbg !94, !tbaa !19
  %33 = fmul <8 x float> %32, %4, !dbg !94
  store <8 x float> %33, ptr %31, align 4, !dbg !94, !tbaa !19
  %34 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 5, i64 0, !dbg !95
  %35 = load <8 x float>, ptr %34, align 4, !dbg !94, !tbaa !19
  %36 = fmul <8 x float> %35, %4, !dbg !94
  store <8 x float> %36, ptr %34, align 4, !dbg !94, !tbaa !19
  %37 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 5, i64 8, !dbg !95
  %38 = load <8 x float>, ptr %37, align 4, !dbg !94, !tbaa !19
  %39 = fmul <8 x float> %38, %4, !dbg !94
  store <8 x float> %39, ptr %37, align 4, !dbg !94, !tbaa !19
  %40 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 6, i64 0, !dbg !95
  %41 = load <8 x float>, ptr %40, align 4, !dbg !94, !tbaa !19
  %42 = fmul <8 x float> %41, %4, !dbg !94
  store <8 x float> %42, ptr %40, align 4, !dbg !94, !tbaa !19
  %43 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 6, i64 8, !dbg !95
  %44 = load <8 x float>, ptr %43, align 4, !dbg !94, !tbaa !19
  %45 = fmul <8 x float> %44, %4, !dbg !94
  store <8 x float> %45, ptr %43, align 4, !dbg !94, !tbaa !19
  %46 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 7, i64 0, !dbg !95
  %47 = load <8 x float>, ptr %46, align 4, !dbg !94, !tbaa !19
  %48 = fmul <8 x float> %47, %4, !dbg !94
  store <8 x float> %48, ptr %46, align 4, !dbg !94, !tbaa !19
  %49 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 7, i64 8, !dbg !95
  %50 = load <8 x float>, ptr %49, align 4, !dbg !94, !tbaa !19
  %51 = fmul <8 x float> %50, %4, !dbg !94
  store <8 x float> %51, ptr %49, align 4, !dbg !94, !tbaa !19
  %52 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 8, i64 0, !dbg !95
  %53 = load <8 x float>, ptr %52, align 4, !dbg !94, !tbaa !19
  %54 = fmul <8 x float> %53, %4, !dbg !94
  store <8 x float> %54, ptr %52, align 4, !dbg !94, !tbaa !19
  %55 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 8, i64 8, !dbg !95
  %56 = load <8 x float>, ptr %55, align 4, !dbg !94, !tbaa !19
  %57 = fmul <8 x float> %56, %4, !dbg !94
  store <8 x float> %57, ptr %55, align 4, !dbg !94, !tbaa !19
  %58 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 9, i64 0, !dbg !95
  %59 = load <8 x float>, ptr %58, align 4, !dbg !94, !tbaa !19
  %60 = fmul <8 x float> %59, %4, !dbg !94
  store <8 x float> %60, ptr %58, align 4, !dbg !94, !tbaa !19
  %61 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 9, i64 8, !dbg !95
  %62 = load <8 x float>, ptr %61, align 4, !dbg !94, !tbaa !19
  %63 = fmul <8 x float> %62, %4, !dbg !94
  store <8 x float> %63, ptr %61, align 4, !dbg !94, !tbaa !19
  %64 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 10, i64 0, !dbg !95
  %65 = load <8 x float>, ptr %64, align 4, !dbg !94, !tbaa !19
  %66 = fmul <8 x float> %65, %4, !dbg !94
  store <8 x float> %66, ptr %64, align 4, !dbg !94, !tbaa !19
  %67 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 10, i64 8, !dbg !95
  %68 = load <8 x float>, ptr %67, align 4, !dbg !94, !tbaa !19
  %69 = fmul <8 x float> %68, %4, !dbg !94
  store <8 x float> %69, ptr %67, align 4, !dbg !94, !tbaa !19
  %70 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 11, i64 0, !dbg !95
  %71 = load <8 x float>, ptr %70, align 4, !dbg !94, !tbaa !19
  %72 = fmul <8 x float> %71, %4, !dbg !94
  store <8 x float> %72, ptr %70, align 4, !dbg !94, !tbaa !19
  %73 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 11, i64 8, !dbg !95
  %74 = load <8 x float>, ptr %73, align 4, !dbg !94, !tbaa !19
  %75 = fmul <8 x float> %74, %4, !dbg !94
  store <8 x float> %75, ptr %73, align 4, !dbg !94, !tbaa !19
  %76 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 12, i64 0, !dbg !95
  %77 = load <8 x float>, ptr %76, align 4, !dbg !94, !tbaa !19
  %78 = fmul <8 x float> %77, %4, !dbg !94
  store <8 x float> %78, ptr %76, align 4, !dbg !94, !tbaa !19
  %79 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 12, i64 8, !dbg !95
  %80 = load <8 x float>, ptr %79, align 4, !dbg !94, !tbaa !19
  %81 = fmul <8 x float> %80, %4, !dbg !94
  store <8 x float> %81, ptr %79, align 4, !dbg !94, !tbaa !19
  %82 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 13, i64 0, !dbg !95
  %83 = load <8 x float>, ptr %82, align 4, !dbg !94, !tbaa !19
  %84 = fmul <8 x float> %83, %4, !dbg !94
  store <8 x float> %84, ptr %82, align 4, !dbg !94, !tbaa !19
  %85 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 13, i64 8, !dbg !95
  %86 = load <8 x float>, ptr %85, align 4, !dbg !94, !tbaa !19
  %87 = fmul <8 x float> %86, %4, !dbg !94
  store <8 x float> %87, ptr %85, align 4, !dbg !94, !tbaa !19
  %88 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 14, i64 0, !dbg !95
  %89 = load <8 x float>, ptr %88, align 4, !dbg !94, !tbaa !19
  %90 = fmul <8 x float> %89, %4, !dbg !94
  store <8 x float> %90, ptr %88, align 4, !dbg !94, !tbaa !19
  %91 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 14, i64 8, !dbg !95
  %92 = load <8 x float>, ptr %91, align 4, !dbg !94, !tbaa !19
  %93 = fmul <8 x float> %92, %4, !dbg !94
  store <8 x float> %93, ptr %91, align 4, !dbg !94, !tbaa !19
  %94 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 15, i64 0, !dbg !95
  %95 = load <8 x float>, ptr %94, align 4, !dbg !94, !tbaa !19
  %96 = fmul <8 x float> %95, %4, !dbg !94
  store <8 x float> %96, ptr %94, align 4, !dbg !94, !tbaa !19
  %97 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 15, i64 8, !dbg !95
  %98 = load <8 x float>, ptr %97, align 4, !dbg !94, !tbaa !19
  %99 = fmul <8 x float> %98, %4, !dbg !94
  store <8 x float> %99, ptr %97, align 4, !dbg !94, !tbaa !19
  ret ptr %0, !dbg !96
}

; Function Attrs: mustprogress nounwind uwtable
define weak_odr dso_local void @_ZNK6MatrixIfLm16ELm16EE9transposeEv(ptr dead_on_unwind noalias writable sret(%struct.Matrix.1) align 4 %0, ptr noundef nonnull align 4 dereferenceable(1024) %1) local_unnamed_addr #0 comdat align 2 !dbg !97 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1024) %0, i8 0, i64 1024, i1 false), !dbg !98
  %3 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 0, !dbg !99
  %4 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %3, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  store <8 x float> %4, ptr %0, align 4, !dbg !101, !tbaa !19
  %5 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 1, !dbg !101
  %6 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %5, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %7 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 1, i64 0, !dbg !102
  store <8 x float> %6, ptr %7, align 4, !dbg !101, !tbaa !19
  %8 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 2, !dbg !101
  %9 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %8, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %10 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 2, i64 0, !dbg !102
  store <8 x float> %9, ptr %10, align 4, !dbg !101, !tbaa !19
  %11 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 3, !dbg !101
  %12 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %11, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %13 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 3, i64 0, !dbg !102
  store <8 x float> %12, ptr %13, align 4, !dbg !101, !tbaa !19
  %14 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 4, !dbg !101
  %15 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %14, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %16 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 4, i64 0, !dbg !102
  store <8 x float> %15, ptr %16, align 4, !dbg !101, !tbaa !19
  %17 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 5, !dbg !101
  %18 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %17, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %19 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 5, i64 0, !dbg !102
  store <8 x float> %18, ptr %19, align 4, !dbg !101, !tbaa !19
  %20 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 6, !dbg !101
  %21 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %20, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %22 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 6, i64 0, !dbg !102
  store <8 x float> %21, ptr %22, align 4, !dbg !101, !tbaa !19
  %23 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 7, !dbg !101
  %24 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %23, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %25 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 7, i64 0, !dbg !102
  store <8 x float> %24, ptr %25, align 4, !dbg !101, !tbaa !19
  %26 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 8, !dbg !101
  %27 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %26, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %28 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 8, i64 0, !dbg !102
  store <8 x float> %27, ptr %28, align 4, !dbg !101, !tbaa !19
  %29 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 9, !dbg !101
  %30 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %29, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %31 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 9, i64 0, !dbg !102
  store <8 x float> %30, ptr %31, align 4, !dbg !101, !tbaa !19
  %32 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 10, !dbg !101
  %33 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %32, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %34 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 10, i64 0, !dbg !102
  store <8 x float> %33, ptr %34, align 4, !dbg !101, !tbaa !19
  %35 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 11, !dbg !101
  %36 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %35, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %37 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 11, i64 0, !dbg !102
  store <8 x float> %36, ptr %37, align 4, !dbg !101, !tbaa !19
  %38 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 12, !dbg !101
  %39 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %38, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %40 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 12, i64 0, !dbg !102
  store <8 x float> %39, ptr %40, align 4, !dbg !101, !tbaa !19
  %41 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 13, !dbg !101
  %42 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %41, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %43 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 13, i64 0, !dbg !102
  store <8 x float> %42, ptr %43, align 4, !dbg !101, !tbaa !19
  %44 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 14, !dbg !101
  %45 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %44, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %46 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 14, i64 0, !dbg !102
  store <8 x float> %45, ptr %46, align 4, !dbg !101, !tbaa !19
  %47 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 0, i64 1, i64 2, i64 3, i64 4, i64 5, i64 6, i64 7>, i64 15, !dbg !101
  %48 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %47, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %49 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 15, i64 0, !dbg !102
  store <8 x float> %48, ptr %49, align 4, !dbg !101, !tbaa !19
  %50 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 0, !dbg !99
  %51 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %50, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %52 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 0, i64 8, !dbg !102
  store <8 x float> %51, ptr %52, align 4, !dbg !101, !tbaa !19
  %53 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 1, !dbg !101
  %54 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %53, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %55 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 1, i64 8, !dbg !102
  store <8 x float> %54, ptr %55, align 4, !dbg !101, !tbaa !19
  %56 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 2, !dbg !101
  %57 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %56, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %58 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 2, i64 8, !dbg !102
  store <8 x float> %57, ptr %58, align 4, !dbg !101, !tbaa !19
  %59 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 3, !dbg !101
  %60 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %59, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %61 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 3, i64 8, !dbg !102
  store <8 x float> %60, ptr %61, align 4, !dbg !101, !tbaa !19
  %62 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 4, !dbg !101
  %63 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %62, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %64 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 4, i64 8, !dbg !102
  store <8 x float> %63, ptr %64, align 4, !dbg !101, !tbaa !19
  %65 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 5, !dbg !101
  %66 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %65, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %67 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 5, i64 8, !dbg !102
  store <8 x float> %66, ptr %67, align 4, !dbg !101, !tbaa !19
  %68 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 6, !dbg !101
  %69 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %68, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %70 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 6, i64 8, !dbg !102
  store <8 x float> %69, ptr %70, align 4, !dbg !101, !tbaa !19
  %71 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 7, !dbg !101
  %72 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %71, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %73 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 7, i64 8, !dbg !102
  store <8 x float> %72, ptr %73, align 4, !dbg !101, !tbaa !19
  %74 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 8, !dbg !101
  %75 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %74, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %76 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 8, i64 8, !dbg !102
  store <8 x float> %75, ptr %76, align 4, !dbg !101, !tbaa !19
  %77 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 9, !dbg !101
  %78 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %77, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %79 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 9, i64 8, !dbg !102
  store <8 x float> %78, ptr %79, align 4, !dbg !101, !tbaa !19
  %80 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 10, !dbg !101
  %81 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %80, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %82 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 10, i64 8, !dbg !102
  store <8 x float> %81, ptr %82, align 4, !dbg !101, !tbaa !19
  %83 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 11, !dbg !101
  %84 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %83, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %85 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 11, i64 8, !dbg !102
  store <8 x float> %84, ptr %85, align 4, !dbg !101, !tbaa !19
  %86 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 12, !dbg !101
  %87 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %86, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %88 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 12, i64 8, !dbg !102
  store <8 x float> %87, ptr %88, align 4, !dbg !101, !tbaa !19
  %89 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 13, !dbg !101
  %90 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %89, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %91 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 13, i64 8, !dbg !102
  store <8 x float> %90, ptr %91, align 4, !dbg !101, !tbaa !19
  %92 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 14, !dbg !101
  %93 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %92, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %94 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 14, i64 8, !dbg !102
  store <8 x float> %93, ptr %94, align 4, !dbg !101, !tbaa !19
  %95 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, <8 x i64> <i64 8, i64 9, i64 10, i64 11, i64 12, i64 13, i64 14, i64 15>, i64 15, !dbg !101
  %96 = tail call <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr> %95, i32 4, <8 x i1> <i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true, i1 true>, <8 x float> poison), !dbg !100, !tbaa !19
  %97 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 15, i64 8, !dbg !102
  store <8 x float> %96, ptr %97, align 4, !dbg !101, !tbaa !19
  ret void, !dbg !103
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @_Z8t11_mul4R6MatrixIfLm4ELm4EERKS0_S3_(ptr nocapture noundef nonnull writeonly align 4 dereferenceable(64) %0, ptr nocapture noundef nonnull readonly align 4 dereferenceable(64) %1, ptr nocapture noundef nonnull readonly align 4 dereferenceable(64) %2) local_unnamed_addr #3 !dbg !104 {
  %4 = getelementptr inbounds [4 x [4 x float]], ptr %2, i64 0, i64 3, i64 0, !dbg !105
  %5 = getelementptr inbounds [4 x [4 x float]], ptr %2, i64 0, i64 1, i64 0
  %6 = getelementptr inbounds [4 x [4 x float]], ptr %2, i64 0, i64 2, i64 0
  %7 = load <8 x float>, ptr %1, align 4, !dbg !108
  %8 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 0, i64 1, !dbg !108
  %9 = load <8 x float>, ptr %8, align 4, !dbg !108
  %10 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 0, i64 2, !dbg !108
  %11 = load <8 x float>, ptr %10, align 4, !dbg !108
  %12 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 0, i64 3, !dbg !108
  %13 = load <8 x float>, ptr %12, align 4, !dbg !108
  %14 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 0, !dbg !108
  %15 = load float, ptr %14, align 4, !dbg !108, !tbaa !19, !noalias !109
  %16 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 1, !dbg !108
  %17 = load float, ptr %16, align 4, !dbg !108, !tbaa !19, !noalias !109
  %18 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 2, !dbg !108
  %19 = load float, ptr %18, align 4, !dbg !108, !tbaa !19, !noalias !109
  %20 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 1, i64 3, !dbg !108
  %21 = load float, ptr %20, align 4, !dbg !108, !tbaa !19, !noalias !109
  %22 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 0, !dbg !108
  %23 = load <8 x float>, ptr %22, align 4, !dbg !108
  %24 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 1, !dbg !108
  %25 = load <4 x float>, ptr %24, align 4, !dbg !108
  %26 = shufflevector <4 x float> %25, <4 x float> poison, <8 x i32> <i32 0, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !108
  %27 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 2, !dbg !108
  %28 = load <4 x float>, ptr %27, align 4, !dbg !108
  %29 = shufflevector <4 x float> %28, <4 x float> poison, <8 x i32> <i32 0, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !108
  %30 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 2, i64 3, !dbg !108
  %31 = load <4 x float>, ptr %30, align 4, !dbg !108
  %32 = shufflevector <4 x float> %31, <4 x float> poison, <8 x i32> <i32 0, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison, i32 poison>, !dbg !108
  %33 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 0, !dbg !108
  %34 = load float, ptr %33, align 4, !dbg !108, !tbaa !19, !noalias !109
  %35 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 1, !dbg !108
  %36 = load float, ptr %35, align 4, !dbg !108, !tbaa !19, !noalias !109
  %37 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 2, !dbg !108
  %38 = load float, ptr %37, align 4, !dbg !108, !tbaa !19, !noalias !109
  %39 = getelementptr inbounds [4 x [4 x float]], ptr %1, i64 0, i64 3, i64 3, !dbg !108
  %40 = load float, ptr %39, align 4, !dbg !108, !tbaa !19, !noalias !109
  %41 = load <4 x float>, ptr %5, align 4, !dbg !105, !tbaa !19, !noalias !109
  %42 = shufflevector <4 x float> %41, <4 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 0, i32 1, i32 2, i32 3>, !dbg !105
  %43 = load <4 x float>, ptr %6, align 4, !dbg !105, !tbaa !19, !noalias !109
  %44 = shufflevector <4 x float> %43, <4 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 0, i32 1, i32 2, i32 3>, !dbg !105
  %45 = load <4 x float>, ptr %4, align 4, !dbg !105, !tbaa !19, !noalias !109
  %46 = shufflevector <4 x float> %45, <4 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 0, i32 1, i32 2, i32 3>, !dbg !105
  %47 = load <4 x float>, ptr %2, align 4, !tbaa !19, !noalias !109
  %48 = shufflevector <4 x float> %47, <4 x float> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 0, i32 1, i32 2, i32 3>
  %49 = insertelement <8 x float> %7, float %15, i64 1, !dbg !112
  %50 = shufflevector <8 x float> %49, <8 x float> poison, <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1>, !dbg !112
  %51 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %50, <8 x float> %48, <8 x float> zeroinitializer), !dbg !112
  %52 = insertelement <8 x float> %9, float %17, i64 1, !dbg !112
  %53 = shufflevector <8 x float> %52, <8 x float> poison, <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1>, !dbg !112
  %54 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %53, <8 x float> %42, <8 x float> %51), !dbg !112
  %55 = insertelement <8 x float> %11, float %19, i64 1, !dbg !112
  %56 = shufflevector <8 x float> %55, <8 x float> poison, <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1>, !dbg !112
  %57 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %56, <8 x float> %44, <8 x float> %54), !dbg !112
  %58 = insertelement <8 x float> %13, float %21, i64 1, !dbg !112
  %59 = shufflevector <8 x float> %58, <8 x float> poison, <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1>, !dbg !112
  %60 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %59, <8 x float> %46, <8 x float> %57), !dbg !112
  store <8 x float> %60, ptr %0, align 4, !dbg !113
  %61 = getelementptr inbounds i8, ptr %0, i64 32, !dbg !113
  %62 = insertelement <8 x float> %23, float %34, i64 1, !dbg !112
  %63 = shufflevector <8 x float> %62, <8 x float> poison, <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1>, !dbg !112
  %64 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %63, <8 x float> %48, <8 x float> zeroinitializer), !dbg !112
  %65 = insertelement <8 x float> %26, float %36, i64 1, !dbg !112
  %66 = shufflevector <8 x float> %65, <8 x float> poison, <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1>, !dbg !112
  %67 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %66, <8 x float> %42, <8 x float> %64), !dbg !112
  %68 = insertelement <8 x float> %29, float %38, i64 1, !dbg !112
  %69 = shufflevector <8 x float> %68, <8 x float> poison, <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1>, !dbg !112
  %70 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %69, <8 x float> %44, <8 x float> %67), !dbg !112
  %71 = insertelement <8 x float> %32, float %40, i64 1, !dbg !112
  %72 = shufflevector <8 x float> %71, <8 x float> poison, <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1>, !dbg !112
  %73 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %72, <8 x float> %46, <8 x float> %70), !dbg !112
  store <8 x float> %73, ptr %61, align 4, !dbg !113
  ret void, !dbg !114
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z9t11_mul16R6MatrixIfLm16ELm16EERKS0_S3_(ptr nocapture noundef nonnull writeonly align 4 dereferenceable(1024) %0, ptr noundef nonnull align 4 dereferenceable(1024) %1, ptr noundef nonnull align 4 dereferenceable(1024) %2) local_unnamed_addr #0 !dbg !115 {
  %4 = alloca %struct.Matrix.1, align 4
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %4) #9, !dbg !116
  call void @_ZmlIfLm16ELm16ELm16EE6MatrixIT_XT0_EXT2_EERKS0_IS1_XT0_EXT1_EERKS0_IS1_XT1_EXT2_EE(ptr dead_on_unwind nonnull writable sret(%struct.Matrix.1) align 4 %4, ptr noundef nonnull align 4 dereferenceable(1024) %1, ptr noundef nonnull align 4 dereferenceable(1024) %2), !dbg !117
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1024) %0, ptr noundef nonnull align 4 dereferenceable(1024) %4, i64 1024, i1 false), !dbg !118, !tbaa.struct !119
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %4) #9, !dbg !121
  ret void, !dbg !122
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZmlIfLm16ELm16ELm16EE6MatrixIT_XT0_EXT2_EERKS0_IS1_XT0_EXT1_EERKS0_IS1_XT1_EXT2_EE(ptr dead_on_unwind noalias writable sret(%struct.Matrix.1) align 4 %0, ptr noundef nonnull align 4 dereferenceable(1024) %1, ptr noundef nonnull align 4 dereferenceable(1024) %2) local_unnamed_addr #0 comdat !dbg !123 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1024) %0, i8 0, i64 1024, i1 false), !dbg !124
  %4 = load <8 x float>, ptr %2, align 4, !tbaa !19
  %5 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 0, i64 8
  %6 = load <8 x float>, ptr %5, align 4, !tbaa !19
  %7 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 1, i64 0
  %8 = load <8 x float>, ptr %7, align 4, !tbaa !19
  %9 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 1, i64 8
  %10 = load <8 x float>, ptr %9, align 4, !tbaa !19
  %11 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 2, i64 0
  %12 = load <8 x float>, ptr %11, align 4, !tbaa !19
  %13 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 2, i64 8
  %14 = load <8 x float>, ptr %13, align 4, !tbaa !19
  %15 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 3, i64 0
  %16 = load <8 x float>, ptr %15, align 4, !tbaa !19
  %17 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 3, i64 8
  %18 = load <8 x float>, ptr %17, align 4, !tbaa !19
  %19 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 4, i64 0
  %20 = load <8 x float>, ptr %19, align 4, !tbaa !19
  %21 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 4, i64 8
  %22 = load <8 x float>, ptr %21, align 4, !tbaa !19
  %23 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 5, i64 0
  %24 = load <8 x float>, ptr %23, align 4, !tbaa !19
  %25 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 5, i64 8
  %26 = load <8 x float>, ptr %25, align 4, !tbaa !19
  %27 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 6, i64 0
  %28 = load <8 x float>, ptr %27, align 4, !tbaa !19
  %29 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 6, i64 8
  %30 = load <8 x float>, ptr %29, align 4, !tbaa !19
  %31 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 7, i64 0
  %32 = load <8 x float>, ptr %31, align 4, !tbaa !19
  %33 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 7, i64 8
  %34 = load <8 x float>, ptr %33, align 4, !tbaa !19
  %35 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 8, i64 0
  %36 = load <8 x float>, ptr %35, align 4, !tbaa !19
  %37 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 8, i64 8
  %38 = load <8 x float>, ptr %37, align 4, !tbaa !19
  %39 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 9, i64 0
  %40 = load <8 x float>, ptr %39, align 4, !tbaa !19
  %41 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 9, i64 8
  %42 = load <8 x float>, ptr %41, align 4, !tbaa !19
  %43 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 10, i64 0
  %44 = load <8 x float>, ptr %43, align 4, !tbaa !19
  %45 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 10, i64 8
  %46 = load <8 x float>, ptr %45, align 4, !tbaa !19
  %47 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 11, i64 0
  %48 = load <8 x float>, ptr %47, align 4, !tbaa !19
  %49 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 11, i64 8
  %50 = load <8 x float>, ptr %49, align 4, !tbaa !19
  %51 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 12, i64 0
  %52 = load <8 x float>, ptr %51, align 4, !tbaa !19
  %53 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 12, i64 8
  %54 = load <8 x float>, ptr %53, align 4, !tbaa !19
  %55 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 13, i64 0
  %56 = load <8 x float>, ptr %55, align 4, !tbaa !19
  %57 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 13, i64 8
  %58 = load <8 x float>, ptr %57, align 4, !tbaa !19
  %59 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 14, i64 0
  %60 = load <8 x float>, ptr %59, align 4, !tbaa !19
  %61 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 14, i64 8
  %62 = load <8 x float>, ptr %61, align 4, !tbaa !19
  %63 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 15, i64 0
  %64 = load <8 x float>, ptr %63, align 4, !tbaa !19
  %65 = getelementptr inbounds [16 x [16 x float]], ptr %2, i64 0, i64 15, i64 8
  %66 = load <8 x float>, ptr %65, align 4, !tbaa !19
  br label %67, !dbg !125

67:                                               ; preds = %3, %67
  %68 = phi i64 [ 0, %3 ], [ %169, %67 ]
  %69 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %68, i64 8
  %70 = load <8 x float>, ptr %69, align 4, !dbg !126, !tbaa !19
  %71 = getelementptr inbounds [16 x [16 x float]], ptr %0, i64 0, i64 %68, i64 0
  %72 = load <8 x float>, ptr %71, align 4, !dbg !126, !tbaa !19
  %73 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 0, !dbg !127
  %74 = load float, ptr %73, align 4, !dbg !127, !tbaa !19
  %75 = insertelement <8 x float> poison, float %74, i64 0, !dbg !126
  %76 = shufflevector <8 x float> %75, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %77 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %76, <8 x float> %4, <8 x float> %72), !dbg !126
  %78 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %76, <8 x float> %6, <8 x float> %70), !dbg !126
  %79 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 1, !dbg !127
  %80 = load float, ptr %79, align 4, !dbg !127, !tbaa !19
  %81 = insertelement <8 x float> poison, float %80, i64 0, !dbg !126
  %82 = shufflevector <8 x float> %81, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %83 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %82, <8 x float> %8, <8 x float> %77), !dbg !126
  %84 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %82, <8 x float> %10, <8 x float> %78), !dbg !126
  %85 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 2, !dbg !127
  %86 = load float, ptr %85, align 4, !dbg !127, !tbaa !19
  %87 = insertelement <8 x float> poison, float %86, i64 0, !dbg !126
  %88 = shufflevector <8 x float> %87, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %89 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %88, <8 x float> %12, <8 x float> %83), !dbg !126
  %90 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %88, <8 x float> %14, <8 x float> %84), !dbg !126
  %91 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 3, !dbg !127
  %92 = load float, ptr %91, align 4, !dbg !127, !tbaa !19
  %93 = insertelement <8 x float> poison, float %92, i64 0, !dbg !126
  %94 = shufflevector <8 x float> %93, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %95 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %94, <8 x float> %16, <8 x float> %89), !dbg !126
  %96 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %94, <8 x float> %18, <8 x float> %90), !dbg !126
  %97 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 4, !dbg !127
  %98 = load float, ptr %97, align 4, !dbg !127, !tbaa !19
  %99 = insertelement <8 x float> poison, float %98, i64 0, !dbg !126
  %100 = shufflevector <8 x float> %99, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %101 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %100, <8 x float> %20, <8 x float> %95), !dbg !126
  %102 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %100, <8 x float> %22, <8 x float> %96), !dbg !126
  %103 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 5, !dbg !127
  %104 = load float, ptr %103, align 4, !dbg !127, !tbaa !19
  %105 = insertelement <8 x float> poison, float %104, i64 0, !dbg !126
  %106 = shufflevector <8 x float> %105, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %107 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %106, <8 x float> %24, <8 x float> %101), !dbg !126
  %108 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %106, <8 x float> %26, <8 x float> %102), !dbg !126
  %109 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 6, !dbg !127
  %110 = load float, ptr %109, align 4, !dbg !127, !tbaa !19
  %111 = insertelement <8 x float> poison, float %110, i64 0, !dbg !126
  %112 = shufflevector <8 x float> %111, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %113 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %112, <8 x float> %28, <8 x float> %107), !dbg !126
  %114 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %112, <8 x float> %30, <8 x float> %108), !dbg !126
  %115 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 7, !dbg !127
  %116 = load float, ptr %115, align 4, !dbg !127, !tbaa !19
  %117 = insertelement <8 x float> poison, float %116, i64 0, !dbg !126
  %118 = shufflevector <8 x float> %117, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %119 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %118, <8 x float> %32, <8 x float> %113), !dbg !126
  %120 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %118, <8 x float> %34, <8 x float> %114), !dbg !126
  %121 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 8, !dbg !127
  %122 = load float, ptr %121, align 4, !dbg !127, !tbaa !19
  %123 = insertelement <8 x float> poison, float %122, i64 0, !dbg !126
  %124 = shufflevector <8 x float> %123, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %125 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %124, <8 x float> %36, <8 x float> %119), !dbg !126
  %126 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %124, <8 x float> %38, <8 x float> %120), !dbg !126
  %127 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 9, !dbg !127
  %128 = load float, ptr %127, align 4, !dbg !127, !tbaa !19
  %129 = insertelement <8 x float> poison, float %128, i64 0, !dbg !126
  %130 = shufflevector <8 x float> %129, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %131 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %130, <8 x float> %40, <8 x float> %125), !dbg !126
  %132 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %130, <8 x float> %42, <8 x float> %126), !dbg !126
  %133 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 10, !dbg !127
  %134 = load float, ptr %133, align 4, !dbg !127, !tbaa !19
  %135 = insertelement <8 x float> poison, float %134, i64 0, !dbg !126
  %136 = shufflevector <8 x float> %135, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %137 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %136, <8 x float> %44, <8 x float> %131), !dbg !126
  %138 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %136, <8 x float> %46, <8 x float> %132), !dbg !126
  %139 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 11, !dbg !127
  %140 = load float, ptr %139, align 4, !dbg !127, !tbaa !19
  %141 = insertelement <8 x float> poison, float %140, i64 0, !dbg !126
  %142 = shufflevector <8 x float> %141, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %143 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %142, <8 x float> %48, <8 x float> %137), !dbg !126
  %144 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %142, <8 x float> %50, <8 x float> %138), !dbg !126
  %145 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 12, !dbg !127
  %146 = load float, ptr %145, align 4, !dbg !127, !tbaa !19
  %147 = insertelement <8 x float> poison, float %146, i64 0, !dbg !126
  %148 = shufflevector <8 x float> %147, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %149 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %148, <8 x float> %52, <8 x float> %143), !dbg !126
  %150 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %148, <8 x float> %54, <8 x float> %144), !dbg !126
  %151 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 13, !dbg !127
  %152 = load float, ptr %151, align 4, !dbg !127, !tbaa !19
  %153 = insertelement <8 x float> poison, float %152, i64 0, !dbg !126
  %154 = shufflevector <8 x float> %153, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %155 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %154, <8 x float> %56, <8 x float> %149), !dbg !126
  %156 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %154, <8 x float> %58, <8 x float> %150), !dbg !126
  %157 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 14, !dbg !127
  %158 = load float, ptr %157, align 4, !dbg !127, !tbaa !19
  %159 = insertelement <8 x float> poison, float %158, i64 0, !dbg !126
  %160 = shufflevector <8 x float> %159, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %161 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %160, <8 x float> %60, <8 x float> %155), !dbg !126
  %162 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %160, <8 x float> %62, <8 x float> %156), !dbg !126
  %163 = getelementptr inbounds [16 x [16 x float]], ptr %1, i64 0, i64 %68, i64 15, !dbg !127
  %164 = load float, ptr %163, align 4, !dbg !127, !tbaa !19
  %165 = insertelement <8 x float> poison, float %164, i64 0, !dbg !126
  %166 = shufflevector <8 x float> %165, <8 x float> poison, <8 x i32> zeroinitializer, !dbg !126
  %167 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %166, <8 x float> %64, <8 x float> %161), !dbg !126
  %168 = tail call <8 x float> @llvm.fmuladd.v8f32(<8 x float> %166, <8 x float> %66, <8 x float> %162), !dbg !126
  store <8 x float> %167, ptr %71, align 4, !dbg !126, !tbaa !19
  store <8 x float> %168, ptr %69, align 4, !dbg !126, !tbaa !19
  %169 = add nuw nsw i64 %68, 1, !dbg !128
  %170 = icmp eq i64 %169, 16, !dbg !129
  br i1 %170, label %171, label %67, !dbg !125, !llvm.loop !130

171:                                              ; preds = %67
  ret void, !dbg !132
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z10t11_axpy16R6MatrixIfLm16ELm16EEfRKS0_S3_(ptr nocapture noundef nonnull writeonly align 4 dereferenceable(1024) %0, float noundef %1, ptr nocapture noundef nonnull readonly align 4 dereferenceable(1024) %2, ptr noundef nonnull align 4 dereferenceable(1024) %3) local_unnamed_addr #0 !dbg !133 {
  %5 = alloca %struct.Matrix.1, align 8
  %6 = alloca %struct.Matrix.1, align 8
  %7 = alloca [16 x [16 x float]], align 4
  %8 = alloca [16 x [16 x float]], align 8
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %7), !dbg !134
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %6), !dbg !135
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1024) %6, ptr noundef nonnull align 4 dereferenceable(1024) %2, i64 1024, i1 false), !dbg !138
  %9 = call noundef nonnull align 4 dereferenceable(1024) ptr @_ZN6MatrixIfLm16ELm16EEmLEf(ptr noundef nonnull align 4 dereferenceable(1024) %6, float noundef %1), !dbg !135, !noalias !139
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1024) %8, ptr noundef nonnull align 4 dereferenceable(1024) %9, i64 1024, i1 false), !dbg !142, !tbaa.struct !119
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %6), !dbg !143
  call void @llvm.lifetime.start.p0(i64 1024, ptr nonnull %5), !dbg !144
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(1024) %5, ptr noundef nonnull align 8 dereferenceable(1024) %8, i64 1024, i1 false), !dbg !144
  %10 = call noundef nonnull align 4 dereferenceable(1024) ptr @_ZN6MatrixIfLm16ELm16EEpLERKS0_(ptr noundef nonnull align 4 dereferenceable(1024) %5, ptr noundef nonnull align 4 dereferenceable(1024) %3), !dbg !144, !noalias !147
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1024) %7, ptr noundef nonnull align 4 dereferenceable(1024) %10, i64 1024, i1 false), !dbg !150, !tbaa.struct !119
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %5), !dbg !151
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(1024) %0, ptr noundef nonnull align 4 dereferenceable(1024) %7, i64 1024, i1 false), !dbg !152, !tbaa.struct !119
  call void @llvm.lifetime.end.p0(i64 1024, ptr nonnull %7), !dbg !153
  ret void, !dbg !154
}

; Function Attrs: mustprogress nounwind uwtable
define dso_local void @_Z8t11_rectRK6MatrixIdLm3ELm7EERKS_IdLm7ELm5EE(ptr dead_on_unwind noalias writable sret(%struct.Matrix.2) align 8 %0, ptr noundef nonnull align 8 dereferenceable(168) %1, ptr noundef nonnull align 8 dereferenceable(280) %2) local_unnamed_addr #0 !dbg !155 {
  tail call void @_ZmlIdLm3ELm7ELm5EE6MatrixIT_XT0_EXT2_EERKS0_IS1_XT0_EXT1_EERKS0_IS1_XT1_EXT2_EE(ptr dead_on_unwind writable sret(%struct.Matrix.2) align 8 %0, ptr noundef nonnull align 8 dereferenceable(168) %1, ptr noundef nonnull align 8 dereferenceable(280) %2), !dbg !156
  ret void, !dbg !157
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZmlIdLm3ELm7ELm5EE6MatrixIT_XT0_EXT2_EERKS0_IS1_XT0_EXT1_EERKS0_IS1_XT1_EXT2_EE(ptr dead_on_unwind noalias writable sret(%struct.Matrix.2) align 8 %0, ptr noundef nonnull align 8 dereferenceable(168) %1, ptr noundef nonnull align 8 dereferenceable(280) %2) local_unnamed_addr #0 comdat !dbg !158 {
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(120) %0, i8 0, i64 120, i1 false), !dbg !159
  %4 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 6, i64 4
  %5 = load double, ptr %4, align 8, !tbaa !48
  %6 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 6, i64 3
  %7 = load <2 x double>, ptr %6, align 8
  %8 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 6, i64 2
  %9 = load <2 x double>, ptr %8, align 8
  %10 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 6, i64 1
  %11 = load <4 x double>, ptr %10, align 8
  %12 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 6, i64 0, !dbg !160
  %13 = load <4 x double>, ptr %12, align 8
  %14 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 5, i64 4
  %15 = load <4 x double>, ptr %14, align 8
  %16 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 5, i64 3
  %17 = load <4 x double>, ptr %16, align 8
  %18 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 5, i64 2
  %19 = load <4 x double>, ptr %18, align 8
  %20 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 5, i64 1
  %21 = load <4 x double>, ptr %20, align 8
  %22 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 5, i64 0
  %23 = load <4 x double>, ptr %22, align 8
  %24 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 4, i64 4
  %25 = load <4 x double>, ptr %24, align 8
  %26 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 4, i64 3
  %27 = load <4 x double>, ptr %26, align 8
  %28 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 4, i64 2
  %29 = load <4 x double>, ptr %28, align 8
  %30 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 4, i64 1
  %31 = load <4 x double>, ptr %30, align 8
  %32 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 4, i64 0
  %33 = load <4 x double>, ptr %32, align 8
  %34 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 3, i64 4
  %35 = load <4 x double>, ptr %34, align 8
  %36 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 3, i64 3
  %37 = load <4 x double>, ptr %36, align 8
  %38 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 3, i64 2
  %39 = load <4 x double>, ptr %38, align 8
  %40 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 3, i64 1
  %41 = load <4 x double>, ptr %40, align 8
  %42 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 3, i64 0
  %43 = load <4 x double>, ptr %42, align 8
  %44 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 2, i64 4
  %45 = load <4 x double>, ptr %44, align 8
  %46 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 2, i64 3
  %47 = load <4 x double>, ptr %46, align 8
  %48 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 2, i64 2
  %49 = load <4 x double>, ptr %48, align 8
  %50 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 2, i64 1
  %51 = load <4 x double>, ptr %50, align 8
  %52 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 2, i64 0
  %53 = load <4 x double>, ptr %52, align 8
  %54 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 1, i64 4
  %55 = load <4 x double>, ptr %54, align 8
  %56 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 1, i64 3
  %57 = load <4 x double>, ptr %56, align 8
  %58 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 1, i64 2
  %59 = load <4 x double>, ptr %58, align 8
  %60 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 1, i64 1
  %61 = load <4 x double>, ptr %60, align 8
  %62 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 1, i64 0
  %63 = load <4 x double>, ptr %62, align 8
  %64 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 0, i64 4
  %65 = load <4 x double>, ptr %64, align 8
  %66 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 0, i64 3
  %67 = load <4 x double>, ptr %66, align 8
  %68 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 0, i64 2
  %69 = load <4 x double>, ptr %68, align 8
  %70 = getelementptr inbounds [7 x [5 x double]], ptr %2, i64 0, i64 0, i64 1
  %71 = load <4 x double>, ptr %70, align 8
  %72 = load <4 x double>, ptr %2, align 8
  %73 = shufflevector <4 x double> %72, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %74 = shufflevector <4 x double> %71, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %75 = shufflevector <4 x double> %69, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %76 = shufflevector <4 x double> %67, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %77 = shufflevector <4 x double> %65, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %78 = shufflevector <4 x double> %63, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %79 = shufflevector <4 x double> %61, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %80 = shufflevector <4 x double> %59, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %81 = shufflevector <4 x double> %57, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %82 = shufflevector <4 x double> %55, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %83 = shufflevector <4 x double> %53, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %84 = shufflevector <4 x double> %51, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %85 = shufflevector <4 x double> %49, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %86 = shufflevector <4 x double> %47, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %87 = shufflevector <4 x double> %45, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %88 = shufflevector <4 x double> %43, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %89 = shufflevector <4 x double> %41, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %90 = shufflevector <4 x double> %39, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %91 = shufflevector <4 x double> %37, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %92 = shufflevector <4 x double> %35, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %93 = shufflevector <4 x double> %33, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %94 = shufflevector <4 x double> %31, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %95 = shufflevector <4 x double> %29, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %96 = shufflevector <4 x double> %27, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %97 = shufflevector <4 x double> %25, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %98 = shufflevector <4 x double> %23, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %99 = shufflevector <4 x double> %21, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %100 = shufflevector <4 x double> %19, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %101 = shufflevector <4 x double> %17, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %102 = shufflevector <4 x double> %15, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %103 = shufflevector <4 x double> %13, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %104 = shufflevector <4 x double> %11, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %105 = shufflevector <2 x double> %9, <2 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %106 = shufflevector <2 x double> %7, <2 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %107 = insertelement <4 x double> poison, double %5, i64 0, !dbg !161
  %108 = shufflevector <4 x double> %107, <4 x double> poison, <4 x i32> zeroinitializer, !dbg !161
  %109 = getelementptr inbounds [3 x [7 x double]], ptr %1, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 poison>, i64 0
  %110 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %109, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !162, !tbaa !48
  %111 = getelementptr inbounds [3 x [5 x double]], ptr %0, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 3>, i64 0, !dbg !162
  %112 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %111, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !163, !tbaa !48
  %113 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %110, <4 x double> %73, <4 x double> %112), !dbg !163
  %114 = getelementptr inbounds [3 x [5 x double]], ptr %0, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 3>, i64 1, !dbg !163
  %115 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %114, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !163, !tbaa !48
  %116 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %110, <4 x double> %74, <4 x double> %115), !dbg !163
  %117 = getelementptr inbounds [3 x [5 x double]], ptr %0, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 3>, i64 2, !dbg !163
  %118 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %117, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !163, !tbaa !48
  %119 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %110, <4 x double> %75, <4 x double> %118), !dbg !163
  %120 = getelementptr inbounds [3 x [5 x double]], ptr %0, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 3>, i64 3, !dbg !163
  %121 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %120, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !163, !tbaa !48
  %122 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %110, <4 x double> %76, <4 x double> %121), !dbg !163
  %123 = getelementptr inbounds [3 x [5 x double]], ptr %0, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 3>, i64 4, !dbg !163
  %124 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %123, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !163, !tbaa !48
  %125 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %110, <4 x double> %77, <4 x double> %124), !dbg !163
  %126 = getelementptr inbounds [3 x [7 x double]], ptr %1, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 poison>, i64 1, !dbg !163
  %127 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %126, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !162, !tbaa !48
  %128 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %127, <4 x double> %78, <4 x double> %113), !dbg !163
  %129 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %127, <4 x double> %79, <4 x double> %116), !dbg !163
  %130 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %127, <4 x double> %80, <4 x double> %119), !dbg !163
  %131 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %127, <4 x double> %81, <4 x double> %122), !dbg !163
  %132 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %127, <4 x double> %82, <4 x double> %125), !dbg !163
  %133 = getelementptr inbounds [3 x [7 x double]], ptr %1, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 poison>, i64 2, !dbg !163
  %134 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %133, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !162, !tbaa !48
  %135 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %134, <4 x double> %83, <4 x double> %128), !dbg !163
  %136 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %134, <4 x double> %84, <4 x double> %129), !dbg !163
  %137 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %134, <4 x double> %85, <4 x double> %130), !dbg !163
  %138 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %134, <4 x double> %86, <4 x double> %131), !dbg !163
  %139 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %134, <4 x double> %87, <4 x double> %132), !dbg !163
  %140 = getelementptr inbounds [3 x [7 x double]], ptr %1, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 poison>, i64 3, !dbg !163
  %141 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %140, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !162, !tbaa !48
  %142 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %141, <4 x double> %88, <4 x double> %135), !dbg !163
  %143 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %141, <4 x double> %89, <4 x double> %136), !dbg !163
  %144 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %141, <4 x double> %90, <4 x double> %137), !dbg !163
  %145 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %141, <4 x double> %91, <4 x double> %138), !dbg !163
  %146 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %141, <4 x double> %92, <4 x double> %139), !dbg !163
  %147 = getelementptr inbounds [3 x [7 x double]], ptr %1, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 poison>, i64 4, !dbg !163
  %148 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %147, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !162, !tbaa !48
  %149 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %148, <4 x double> %93, <4 x double> %142), !dbg !163
  %150 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %148, <4 x double> %94, <4 x double> %143), !dbg !163
  %151 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %148, <4 x double> %95, <4 x double> %144), !dbg !163
  %152 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %148, <4 x double> %96, <4 x double> %145), !dbg !163
  %153 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %148, <4 x double> %97, <4 x double> %146), !dbg !163
  %154 = getelementptr inbounds [3 x [7 x double]], ptr %1, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 poison>, i64 5, !dbg !163
  %155 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %154, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !162, !tbaa !48
  %156 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %155, <4 x double> %98, <4 x double> %149), !dbg !163
  %157 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %155, <4 x double> %99, <4 x double> %150), !dbg !163
  %158 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %155, <4 x double> %100, <4 x double> %151), !dbg !163
  %159 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %155, <4 x double> %101, <4 x double> %152), !dbg !163
  %160 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %155, <4 x double> %102, <4 x double> %153), !dbg !163
  %161 = getelementptr inbounds [3 x [7 x double]], ptr %1, i64 0, <4 x i64> <i64 0, i64 1, i64 2, i64 poison>, i64 6, !dbg !163
  %162 = tail call <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr> %161, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>, <4 x double> poison), !dbg !162, !tbaa !48
  %163 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %162, <4 x double> %103, <4 x double> %156), !dbg !163
  tail call void @llvm.masked.scatter.v4f64.v4p0(<4 x double> %163, <4 x ptr> %111, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>), !dbg !163, !tbaa !48
  %164 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %162, <4 x double> %104, <4 x double> %157), !dbg !163
  tail call void @llvm.masked.scatter.v4f64.v4p0(<4 x double> %164, <4 x ptr> %114, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>), !dbg !163, !tbaa !48
  %165 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %162, <4 x double> %105, <4 x double> %158), !dbg !163
  tail call void @llvm.masked.scatter.v4f64.v4p0(<4 x double> %165, <4 x ptr> %117, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>), !dbg !163, !tbaa !48
  %166 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %162, <4 x double> %106, <4 x double> %159), !dbg !163
  tail call void @llvm.masked.scatter.v4f64.v4p0(<4 x double> %166, <4 x ptr> %120, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>), !dbg !163, !tbaa !48
  %167 = tail call <4 x double> @llvm.fmuladd.v4f64(<4 x double> %162, <4 x double> %108, <4 x double> %160), !dbg !163
  tail call void @llvm.masked.scatter.v4f64.v4p0(<4 x double> %167, <4 x ptr> %123, i32 8, <4 x i1> <i1 true, i1 true, i1 true, i1 false>), !dbg !163, !tbaa !48
  ret void, !dbg !164
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef float @_Z13t11_trace_ataRK6MatrixIfLm4ELm4EE(ptr nocapture noundef nonnull readonly align 4 dereferenceable(64) %0) local_unnamed_addr #5 !dbg !165 {
  %2 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 0, i64 2, !dbg !166
  %3 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 0, !dbg !166
  %4 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 1, i64 2, !dbg !166
  %5 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 0, !dbg !166
  %6 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 2, i64 2, !dbg !166
  %7 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 0, !dbg !166
  %8 = getelementptr inbounds [4 x [4 x float]], ptr %0, i64 0, i64 3, i64 2, !dbg !166
  %9 = load <2 x float>, ptr %0, align 4, !dbg !166, !tbaa !19, !noalias !10
  %10 = load <2 x float>, ptr %3, align 4, !dbg !166, !tbaa !19, !noalias !10
  %11 = load <2 x float>, ptr %5, align 4, !dbg !166, !tbaa !19, !noalias !10
  %12 = load <2 x float>, ptr %7, align 4, !dbg !166, !tbaa !19, !noalias !10
  %13 = tail call <2 x float> @llvm.fmuladd.v2f32(<2 x float> %9, <2 x float> %9, <2 x float> zeroinitializer), !dbg !168
  %14 = tail call <2 x float> @llvm.fmuladd.v2f32(<2 x float> %10, <2 x float> %10, <2 x float> %13), !dbg !168
  %15 = tail call <2 x float> @llvm.fmuladd.v2f32(<2 x float> %11, <2 x float> %11, <2 x float> %14), !dbg !168
  %16 = tail call <2 x float> @llvm.fmuladd.v2f32(<2 x float> %12, <2 x float> %12, <2 x float> %15), !dbg !168
  %17 = fadd <2 x float> %16, <float 1.000000e+00, float 1.000000e+00>, !dbg !170
  %18 = load <2 x float>, ptr %2, align 4, !dbg !166, !tbaa !19, !noalias !10
  %19 = load <2 x float>, ptr %4, align 4, !dbg !166, !tbaa !19, !noalias !10
  %20 = load <2 x float>, ptr %6, align 4, !dbg !166, !tbaa !19, !noalias !10
  %21 = load <2 x float>, ptr %8, align 4, !dbg !166, !tbaa !19, !noalias !10
  %22 = tail call <2 x float> @llvm.fmuladd.v2f32(<2 x float> %18, <2 x float> %18, <2 x float> zeroinitializer), !dbg !168
  %23 = tail call <2 x float> @llvm.fmuladd.v2f32(<2 x float> %19, <2 x float> %19, <2 x float> %22), !dbg !168
  %24 = tail call <2 x float> @llvm.fmuladd.v2f32(<2 x float> %20, <2 x float> %20, <2 x float> %23), !dbg !168
  %25 = tail call <2 x float> @llvm.fmuladd.v2f32(<2 x float> %21, <2 x float> %21, <2 x float> %24), !dbg !168
  %26 = fadd <2 x float> %25, <float 1.000000e+00, float 1.000000e+00>, !dbg !170
  %27 = shufflevector <2 x float> %17, <2 x float> poison, <2 x i32> <i32 1, i32 poison>, !dbg !174
  %28 = fadd <2 x float> %17, %27, !dbg !174
  %29 = fadd <2 x float> %28, %26, !dbg !174
  %30 = shufflevector <2 x float> %26, <2 x float> poison, <2 x i32> <i32 1, i32 poison>, !dbg !174
  %31 = fadd <2 x float> %29, %30, !dbg !174
  %32 = extractelement <2 x float> %31, i64 0, !dbg !174
  ret float %32, !dbg !175
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <8 x float> @llvm.masked.gather.v8f32.v8p0(<8 x ptr>, i32 immarg, <8 x i1>, <8 x float>) #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.fmuladd.v8f32(<8 x float>, <8 x float>, <8 x float>) #7

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(read)
declare <4 x double> @llvm.masked.gather.v4f64.v4p0(<4 x ptr>, i32 immarg, <4 x i1>, <4 x double>) #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x double> @llvm.fmuladd.v4f64(<4 x double>, <4 x double>, <4 x double>) #7

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(write)
declare void @llvm.masked.scatter.v4f64.v4p0(<4 x double>, <4 x ptr>, i32 immarg, <4 x i1>) #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <2 x float> @llvm.fmuladd.v2f32(<2 x float>, <2 x float>, <2 x float>) #7

attributes #0 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(read) }
attributes #7 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(write) }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t11_fixed_matrix.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 8, column: 56, scope: !8)
!12 = !DILocation(line: 8, column: 49, scope: !8)
!13 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!14 = !DILocation(line: 9, column: 68, scope: !13)
!15 = !DILocation(line: 9, column: 61, scope: !13)
!16 = distinct !DISubprogram(name: "identity", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!17 = !DILocation(line: 13, column: 12, scope: !16)
!18 = !DILocation(line: 14, column: 51, scope: !16)
!19 = !{!20, !20, i64 0}
!20 = !{!"float", !21, i64 0}
!21 = !{!"omnipotent char", !22, i64 0}
!22 = !{!"Simple C++ TBAA"}
!23 = !DILocation(line: 14, column: 41, scope: !16)
!24 = !DILocation(line: 15, column: 5, scope: !16)
!25 = distinct !DISubprogram(name: "operator+=", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!26 = !DILocation(line: 20, column: 54, scope: !25)
!27 = !DILocation(line: 20, column: 51, scope: !25)
!28 = !DILocation(line: 20, column: 43, scope: !25)
!29 = !DILocation(line: 21, column: 5, scope: !25)
!30 = distinct !DISubprogram(name: "operator*=", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!31 = !DILocation(line: 25, column: 51, scope: !30)
!32 = !DILocation(line: 25, column: 43, scope: !30)
!33 = !DILocation(line: 26, column: 5, scope: !30)
!34 = distinct !DISubprogram(name: "transpose", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!35 = !DILocation(line: 31, column: 55, scope: !34)
!36 = !DILocation(line: 31, column: 53, scope: !34)
!37 = !DILocation(line: 31, column: 43, scope: !34)
!38 = !DILocation(line: 32, column: 5, scope: !34)
!39 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!40 = !DILocation(line: 8, column: 56, scope: !39)
!41 = !DILocation(line: 8, column: 49, scope: !39)
!42 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!43 = !DILocation(line: 9, column: 68, scope: !42)
!44 = !DILocation(line: 9, column: 61, scope: !42)
!45 = distinct !DISubprogram(name: "identity", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!46 = !DILocation(line: 13, column: 12, scope: !45)
!47 = !DILocation(line: 14, column: 51, scope: !45)
!48 = !{!49, !49, i64 0}
!49 = !{!"double", !21, i64 0}
!50 = !DILocation(line: 14, column: 41, scope: !45)
!51 = !DILocation(line: 15, column: 5, scope: !45)
!52 = distinct !DISubprogram(name: "operator+=", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = !DILocation(line: 19, column: 5, scope: !52)
!54 = !DILocation(line: 20, column: 54, scope: !52)
!55 = !DILocation(line: 20, column: 43, scope: !52)
!56 = !DILocation(line: 20, column: 51, scope: !52)
!57 = !DILocation(line: 19, column: 36, scope: !52)
!58 = !DILocation(line: 19, column: 31, scope: !52)
!59 = distinct !{!59, !53, !60, !61}
!60 = !DILocation(line: 20, column: 62, scope: !52)
!61 = !{!"llvm.loop.mustprogress"}
!62 = !DILocation(line: 21, column: 5, scope: !52)
!63 = distinct !DISubprogram(name: "operator*=", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = !DILocation(line: 25, column: 51, scope: !63)
!65 = !DILocation(line: 25, column: 43, scope: !63)
!66 = !DILocation(line: 26, column: 5, scope: !63)
!67 = distinct !DISubprogram(name: "transpose", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!68 = !DILocation(line: 31, column: 55, scope: !67)
!69 = !DILocation(line: 31, column: 53, scope: !67)
!70 = !DILocation(line: 31, column: 43, scope: !67)
!71 = !DILocation(line: 32, column: 5, scope: !67)
!72 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 8, type: !9, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!73 = !DILocation(line: 8, column: 56, scope: !72)
!74 = !DILocation(line: 8, column: 49, scope: !72)
!75 = distinct !DISubprogram(name: "operator()", scope: !1, file: !1, line: 9, type: !9, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = !DILocation(line: 9, column: 68, scope: !75)
!77 = !DILocation(line: 9, column: 61, scope: !75)
!78 = distinct !DISubprogram(name: "identity", scope: !1, file: !1, line: 11, type: !9, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!79 = !DILocation(line: 13, column: 12, scope: !78)
!80 = !DILocation(line: 14, column: 51, scope: !78)
!81 = !DILocation(line: 14, column: 41, scope: !78)
!82 = !DILocation(line: 15, column: 5, scope: !78)
!83 = distinct !DISubprogram(name: "operator+=", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!84 = !DILocation(line: 19, column: 5, scope: !83)
!85 = !DILocation(line: 20, column: 54, scope: !83)
!86 = !DILocation(line: 20, column: 43, scope: !83)
!87 = !DILocation(line: 20, column: 51, scope: !83)
!88 = !DILocation(line: 19, column: 36, scope: !83)
!89 = !DILocation(line: 19, column: 31, scope: !83)
!90 = distinct !{!90, !84, !91, !61}
!91 = !DILocation(line: 20, column: 62, scope: !83)
!92 = !DILocation(line: 21, column: 5, scope: !83)
!93 = distinct !DISubprogram(name: "operator*=", scope: !1, file: !1, line: 23, type: !9, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!94 = !DILocation(line: 25, column: 51, scope: !93)
!95 = !DILocation(line: 25, column: 43, scope: !93)
!96 = !DILocation(line: 26, column: 5, scope: !93)
!97 = distinct !DISubprogram(name: "transpose", scope: !1, file: !1, line: 28, type: !9, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!98 = !DILocation(line: 29, column: 21, scope: !97)
!99 = !DILocation(line: 30, column: 5, scope: !97)
!100 = !DILocation(line: 31, column: 55, scope: !97)
!101 = !DILocation(line: 31, column: 53, scope: !97)
!102 = !DILocation(line: 31, column: 43, scope: !97)
!103 = !DILocation(line: 32, column: 5, scope: !97)
!104 = distinct !DISubprogram(name: "t11_mul4", scope: !1, file: !1, line: 60, type: !9, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!105 = !DILocation(line: 48, column: 62, scope: !106, inlinedAt: !107)
!106 = distinct !DISubprogram(name: "operator*<float, 4UL, 4UL, 4UL>", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!107 = distinct !DILocation(line: 60, column: 60, scope: !104)
!108 = !DILocation(line: 47, column: 15, scope: !106, inlinedAt: !107)
!109 = !{!110}
!110 = distinct !{!110, !111, !"_ZmlIfLm4ELm4ELm4EE6MatrixIT_XT0_EXT2_EERKS0_IS1_XT0_EXT1_EERKS0_IS1_XT1_EXT2_EE: argument 0"}
!111 = distinct !{!111, !"_ZmlIfLm4ELm4ELm4EE6MatrixIT_XT0_EXT2_EERKS0_IS1_XT0_EXT1_EERKS0_IS1_XT1_EXT2_EE"}
!112 = !DILocation(line: 48, column: 53, scope: !106, inlinedAt: !107)
!113 = !DILocation(line: 60, column: 56, scope: !104)
!114 = !DILocation(line: 60, column: 65, scope: !104)
!115 = distinct !DISubprogram(name: "t11_mul16", scope: !1, file: !1, line: 61, type: !9, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!116 = !DILocation(line: 61, column: 62, scope: !115)
!117 = !DILocation(line: 61, column: 64, scope: !115)
!118 = !DILocation(line: 61, column: 60, scope: !115)
!119 = !{i64 0, i64 1024, !120}
!120 = !{!21, !21, i64 0}
!121 = !DILocation(line: 61, column: 56, scope: !115)
!122 = !DILocation(line: 61, column: 69, scope: !115)
!123 = distinct !DISubprogram(name: "operator*<float, 16UL, 16UL, 16UL>", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!124 = !DILocation(line: 44, column: 19, scope: !123)
!125 = !DILocation(line: 45, column: 3, scope: !123)
!126 = !DILocation(line: 48, column: 53, scope: !123)
!127 = !DILocation(line: 47, column: 15, scope: !123)
!128 = !DILocation(line: 45, column: 34, scope: !123)
!129 = !DILocation(line: 45, column: 29, scope: !123)
!130 = distinct !{!130, !125, !131, !61}
!131 = !DILocation(line: 49, column: 5, scope: !123)
!132 = !DILocation(line: 50, column: 3, scope: !123)
!133 = distinct !DISubprogram(name: "t11_axpy16", scope: !1, file: !1, line: 62, type: !9, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!134 = !DILocation(line: 62, column: 72, scope: !133)
!135 = !DILocation(line: 40, column: 62, scope: !136, inlinedAt: !137)
!136 = distinct !DISubprogram(name: "operator*<float, 16UL, 16UL>", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!137 = distinct !DILocation(line: 62, column: 74, scope: !133)
!138 = !DILocation(line: 62, column: 76, scope: !133)
!139 = !{!140}
!140 = distinct !{!140, !141, !"_ZmlIfLm16ELm16EE6MatrixIT_XT0_EXT1_EES1_S2_: argument 0"}
!141 = distinct !{!141, !"_ZmlIfLm16ELm16EE6MatrixIT_XT0_EXT1_EES1_S2_"}
!142 = !DILocation(line: 40, column: 60, scope: !136, inlinedAt: !137)
!143 = !DILocation(line: 40, column: 53, scope: !136, inlinedAt: !137)
!144 = !DILocation(line: 37, column: 83, scope: !145, inlinedAt: !146)
!145 = distinct !DISubprogram(name: "operator+<float, 16UL, 16UL>", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!146 = distinct !DILocation(line: 62, column: 78, scope: !133)
!147 = !{!148}
!148 = distinct !{!148, !149, !"_ZplIfLm16ELm16EE6MatrixIT_XT0_EXT1_EES2_RKS2_: argument 0"}
!149 = distinct !{!149, !"_ZplIfLm16ELm16EE6MatrixIT_XT0_EXT1_EES2_RKS2_"}
!150 = !DILocation(line: 37, column: 81, scope: !145, inlinedAt: !146)
!151 = !DILocation(line: 37, column: 74, scope: !145, inlinedAt: !146)
!152 = !DILocation(line: 62, column: 70, scope: !133)
!153 = !DILocation(line: 62, column: 66, scope: !133)
!154 = !DILocation(line: 62, column: 83, scope: !133)
!155 = distinct !DISubprogram(name: "t11_rect", scope: !1, file: !1, line: 64, type: !9, scopeLine: 64, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!156 = !DILocation(line: 64, column: 104, scope: !155)
!157 = !DILocation(line: 64, column: 95, scope: !155)
!158 = distinct !DISubprogram(name: "operator*<double, 3UL, 7UL, 5UL>", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!159 = !DILocation(line: 44, column: 19, scope: !158)
!160 = !DILocation(line: 48, column: 62, scope: !158)
!161 = !DILocation(line: 45, column: 3, scope: !158)
!162 = !DILocation(line: 47, column: 15, scope: !158)
!163 = !DILocation(line: 48, column: 53, scope: !158)
!164 = !DILocation(line: 50, column: 3, scope: !158)
!165 = distinct !DISubprogram(name: "t11_trace_ata", scope: !1, file: !1, line: 66, type: !9, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!166 = !DILocation(line: 31, column: 55, scope: !34, inlinedAt: !167)
!167 = distinct !DILocation(line: 67, column: 12, scope: !165)
!168 = !DILocation(line: 48, column: 53, scope: !106, inlinedAt: !169)
!169 = distinct !DILocation(line: 67, column: 24, scope: !165)
!170 = !DILocation(line: 20, column: 51, scope: !25, inlinedAt: !171)
!171 = distinct !DILocation(line: 37, column: 83, scope: !172, inlinedAt: !173)
!172 = distinct !DISubprogram(name: "operator+<float, 4UL, 4UL>", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!173 = distinct !DILocation(line: 67, column: 28, scope: !165)
!174 = !DILocation(line: 69, column: 41, scope: !165)
!175 = !DILocation(line: 70, column: 3, scope: !165)
