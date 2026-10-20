; ModuleID = 'openacc.cpp'
source_filename = "openacc.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%class.bm2 = type { double }
%class.bm1 = type { double }

@__const._Z12main_kernel0PPP6globalIdES0_.array_size = private unnamed_addr constant [3 x i32] [i32 10, i32 10, i32 6], align 4
@__const._Z12main_kernel0PPP6globalIdES0_.array_shadow = private unnamed_addr constant [3 x [2 x i32]] [[2 x i32] [i32 1, i32 1], [2 x i32] [i32 1, i32 1], [2 x i32] [i32 1, i32 1]], align 16

; Function Attrs: mustprogress uwtable
define dso_local void @_Z12main_kernel0PPP6globalIdES0_(ptr noundef %_arg_array, double %_arg_c1.coerce) local_unnamed_addr #0 !dbg !8 {
entry:
  %array = alloca [10 x [10 x [6 x double]]], align 16
  %array_bm2 = alloca [40 x [40 x [192 x %class.bm2]]], align 16
  %array_bm1 = alloca [40 x [40 x [24 x %class.bm1]]], align 16
  %array_size = alloca [3 x i32], align 4
  %array_shadow = alloca [3 x [2 x i32]], align 16
  call void @llvm.lifetime.start.p0(i64 4800, ptr nonnull %array) #4, !dbg !11
  call void @llvm.lifetime.start.p0(i64 2457600, ptr nonnull %array_bm2) #4, !dbg !12
  call void @llvm.lifetime.start.p0(i64 307200, ptr nonnull %array_bm1) #4, !dbg !13
  call void @_Z10distributeIPA40_A24_3bm1IdEPA40_A192_3bm2IdEPPP6globalIdEEvT_T0_T1_i(ptr noundef nonnull %array_bm1, ptr noundef nonnull %array_bm2, ptr noundef %_arg_array, i32 noundef 600), !dbg !14
  call void @_Z13distribute_peIPA10_A6_dPA40_A24_3bm1IdEEvT_T0_i(ptr noundef nonnull %array, ptr noundef nonnull %array_bm1, i32 noundef 600), !dbg !15
  br label %for.cond7.preheader, !dbg !16

for.cond7.preheader:                              ; preds = %entry, %for.end64
  %indvars.iv112 = phi i64 [ 1, %entry ], [ %indvars.iv.next113, %for.end64 ]
  %0 = add nsw i64 %indvars.iv112, -1
  %indvars.iv.next113 = add nuw nsw i64 %indvars.iv112, 1, !dbg !17
  %arrayidx30.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 0, i64 1
  %.pre = load double, ptr %arrayidx30.phi.trans.insert, align 8, !dbg !18, !tbaa !19
  %arrayidx54.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 1, i64 2
  %.pre130 = load double, ptr %arrayidx54.phi.trans.insert, align 16, !dbg !23, !tbaa !19
  %arrayidx30.1.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 0, i64 2
  %.pre131 = load double, ptr %arrayidx30.1.phi.trans.insert, align 16, !dbg !18, !tbaa !19
  %arrayidx54.1.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 1, i64 3
  %.pre132 = load double, ptr %arrayidx54.1.phi.trans.insert, align 8, !dbg !23, !tbaa !19
  %arrayidx30.2.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 0, i64 3
  %.pre133 = load double, ptr %arrayidx30.2.phi.trans.insert, align 8, !dbg !18, !tbaa !19
  %arrayidx54.2.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 1, i64 4
  %.pre134 = load double, ptr %arrayidx54.2.phi.trans.insert, align 16, !dbg !23, !tbaa !19
  %arrayidx30.3.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 0, i64 4
  %.pre135 = load double, ptr %arrayidx30.3.phi.trans.insert, align 16, !dbg !18, !tbaa !19
  br label %for.cond10.preheader, !dbg !24

for.cond10.preheader:                             ; preds = %for.cond7.preheader, %for.cond10.preheader
  %1 = phi double [ %.pre135, %for.cond7.preheader ], [ %mul.3, %for.cond10.preheader ], !dbg !18
  %2 = phi double [ %.pre134, %for.cond7.preheader ], [ %20, %for.cond10.preheader ], !dbg !23
  %3 = phi double [ %.pre133, %for.cond7.preheader ], [ %mul.2, %for.cond10.preheader ], !dbg !18
  %4 = phi double [ %.pre132, %for.cond7.preheader ], [ %17, %for.cond10.preheader ], !dbg !23
  %5 = phi double [ %.pre131, %for.cond7.preheader ], [ %mul.1, %for.cond10.preheader ], !dbg !18
  %6 = phi double [ %.pre130, %for.cond7.preheader ], [ %14, %for.cond10.preheader ], !dbg !23
  %7 = phi double [ %.pre, %for.cond7.preheader ], [ %mul, %for.cond10.preheader ], !dbg !18
  %indvars.iv = phi i64 [ 1, %for.cond7.preheader ], [ %indvars.iv.next, %for.cond10.preheader ]
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !25
  %arrayidx16 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %0, i64 %indvars.iv, i64 1, !dbg !26
  %8 = load double, ptr %arrayidx16, align 8, !dbg !26, !tbaa !19
  %arrayidx22 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv.next113, i64 %indvars.iv, i64 1, !dbg !27
  %9 = load double, ptr %arrayidx22, align 8, !dbg !27, !tbaa !19
  %add23 = fadd double %8, %9, !dbg !28
  %add31 = fadd double %add23, %7, !dbg !29
  %arrayidx38 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv.next, i64 1, !dbg !30
  %10 = load double, ptr %arrayidx38, align 8, !dbg !30, !tbaa !19
  %add39 = fadd double %add31, %10, !dbg !31
  %arrayidx46 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv, i64 0, !dbg !32
  %11 = load double, ptr %arrayidx46, align 16, !dbg !32, !tbaa !19
  %add47 = fadd double %add39, %11, !dbg !33
  %arrayidx54 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv, i64 2, !dbg !23
  %add55 = fadd double %add47, %6, !dbg !34
  %mul = fmul double %add55, 1.000000e-01, !dbg !35
  %arrayidx61 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv, i64 1, !dbg !36
  store double %mul, ptr %arrayidx61, align 8, !dbg !37, !tbaa !19
  %arrayidx16.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %0, i64 %indvars.iv, i64 2, !dbg !26
  %12 = load double, ptr %arrayidx16.1, align 16, !dbg !26, !tbaa !19
  %arrayidx22.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv.next113, i64 %indvars.iv, i64 2, !dbg !27
  %13 = load double, ptr %arrayidx22.1, align 16, !dbg !27, !tbaa !19
  %add23.1 = fadd double %12, %13, !dbg !28
  %add31.1 = fadd double %add23.1, %5, !dbg !29
  %arrayidx38.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv.next, i64 2, !dbg !30
  %14 = load double, ptr %arrayidx38.1, align 16, !dbg !30, !tbaa !19
  %add39.1 = fadd double %add31.1, %14, !dbg !31
  %add47.1 = fadd double %add39.1, %mul, !dbg !33
  %arrayidx54.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv, i64 3, !dbg !23
  %add55.1 = fadd double %add47.1, %4, !dbg !34
  %mul.1 = fmul double %add55.1, 1.000000e-01, !dbg !35
  store double %mul.1, ptr %arrayidx54, align 16, !dbg !37, !tbaa !19
  %arrayidx16.2 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %0, i64 %indvars.iv, i64 3, !dbg !26
  %15 = load double, ptr %arrayidx16.2, align 8, !dbg !26, !tbaa !19
  %arrayidx22.2 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv.next113, i64 %indvars.iv, i64 3, !dbg !27
  %16 = load double, ptr %arrayidx22.2, align 8, !dbg !27, !tbaa !19
  %add23.2 = fadd double %15, %16, !dbg !28
  %add31.2 = fadd double %add23.2, %3, !dbg !29
  %arrayidx38.2 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv.next, i64 3, !dbg !30
  %17 = load double, ptr %arrayidx38.2, align 8, !dbg !30, !tbaa !19
  %add39.2 = fadd double %add31.2, %17, !dbg !31
  %add47.2 = fadd double %add39.2, %mul.1, !dbg !33
  %arrayidx54.2 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv, i64 4, !dbg !23
  %add55.2 = fadd double %add47.2, %2, !dbg !34
  %mul.2 = fmul double %add55.2, 1.000000e-01, !dbg !35
  store double %mul.2, ptr %arrayidx54.1, align 8, !dbg !37, !tbaa !19
  %arrayidx16.3 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %0, i64 %indvars.iv, i64 4, !dbg !26
  %18 = load double, ptr %arrayidx16.3, align 16, !dbg !26, !tbaa !19
  %arrayidx22.3 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv.next113, i64 %indvars.iv, i64 4, !dbg !27
  %19 = load double, ptr %arrayidx22.3, align 16, !dbg !27, !tbaa !19
  %add23.3 = fadd double %18, %19, !dbg !28
  %add31.3 = fadd double %add23.3, %1, !dbg !29
  %arrayidx38.3 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv.next, i64 4, !dbg !30
  %20 = load double, ptr %arrayidx38.3, align 16, !dbg !30, !tbaa !19
  %add39.3 = fadd double %add31.3, %20, !dbg !31
  %add47.3 = fadd double %add39.3, %mul.2, !dbg !33
  %arrayidx54.3 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112, i64 %indvars.iv, i64 5, !dbg !23
  %21 = load double, ptr %arrayidx54.3, align 8, !dbg !23, !tbaa !19
  %add55.3 = fadd double %add47.3, %21, !dbg !34
  %mul.3 = fmul double %add55.3, 1.000000e-01, !dbg !35
  store double %mul.3, ptr %arrayidx54.2, align 16, !dbg !37, !tbaa !19
  %exitcond.not = icmp eq i64 %indvars.iv.next, 9, !dbg !38
  br i1 %exitcond.not, label %for.end64, label %for.cond10.preheader, !dbg !24, !llvm.loop !39

for.end64:                                        ; preds = %for.cond10.preheader
  %exitcond116.not = icmp eq i64 %indvars.iv.next113, 9, !dbg !42
  br i1 %exitcond116.not, label %for.end67, label %for.cond7.preheader, !dbg !16, !llvm.loop !43

for.end67:                                        ; preds = %for.end64
  call void @llvm.lifetime.start.p0(i64 12, ptr nonnull %array_size) #4, !dbg !45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %array_size, ptr noundef nonnull align 4 dereferenceable(12) @__const._Z12main_kernel0PPP6globalIdES0_.array_size, i64 12, i1 false), !dbg !46
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %array_shadow) #4, !dbg !47
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) %array_shadow, ptr noundef nonnull align 16 dereferenceable(24) @__const._Z12main_kernel0PPP6globalIdES0_.array_shadow, i64 24, i1 false), !dbg !48
  call void @_Z9halo_commIPA10_A6_dmPA2_iEvT_T0_iPiT1_(ptr noundef nonnull %array, i64 noundef 8, i32 noundef 3, ptr noundef nonnull %array_size, ptr noundef nonnull %array_shadow), !dbg !49
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %array_shadow) #4, !dbg !50
  call void @llvm.lifetime.end.p0(i64 12, ptr nonnull %array_size) #4, !dbg !50
  br label %for.cond7.preheader.1, !dbg !16

for.cond7.preheader.1:                            ; preds = %for.end64.1, %for.end67
  %indvars.iv112.1 = phi i64 [ 1, %for.end67 ], [ %indvars.iv.next113.1, %for.end64.1 ]
  %22 = add nsw i64 %indvars.iv112.1, -1
  %indvars.iv.next113.1 = add nuw nsw i64 %indvars.iv112.1, 1, !dbg !17
  %arrayidx30.1120.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 0, i64 1
  %.pre136 = load double, ptr %arrayidx30.1120.phi.trans.insert, align 8, !dbg !18, !tbaa !19
  %arrayidx54.1126.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 1, i64 2
  %.pre137 = load double, ptr %arrayidx54.1126.phi.trans.insert, align 16, !dbg !23, !tbaa !19
  %arrayidx30.1.1.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 0, i64 2
  %.pre138 = load double, ptr %arrayidx30.1.1.phi.trans.insert, align 16, !dbg !18, !tbaa !19
  %arrayidx54.1.1.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 1, i64 3
  %.pre139 = load double, ptr %arrayidx54.1.1.phi.trans.insert, align 8, !dbg !23, !tbaa !19
  %arrayidx30.2.1.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 0, i64 3
  %.pre140 = load double, ptr %arrayidx30.2.1.phi.trans.insert, align 8, !dbg !18, !tbaa !19
  %arrayidx54.2.1.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 1, i64 4
  %.pre141 = load double, ptr %arrayidx54.2.1.phi.trans.insert, align 16, !dbg !23, !tbaa !19
  %arrayidx30.3.1.phi.trans.insert = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 0, i64 4
  %.pre142 = load double, ptr %arrayidx30.3.1.phi.trans.insert, align 16, !dbg !18, !tbaa !19
  br label %for.cond10.preheader.1, !dbg !24

for.cond10.preheader.1:                           ; preds = %for.cond10.preheader.1, %for.cond7.preheader.1
  %23 = phi double [ %.pre142, %for.cond7.preheader.1 ], [ %mul.3.1, %for.cond10.preheader.1 ], !dbg !18
  %24 = phi double [ %.pre141, %for.cond7.preheader.1 ], [ %42, %for.cond10.preheader.1 ], !dbg !23
  %25 = phi double [ %.pre140, %for.cond7.preheader.1 ], [ %mul.2.1, %for.cond10.preheader.1 ], !dbg !18
  %26 = phi double [ %.pre139, %for.cond7.preheader.1 ], [ %39, %for.cond10.preheader.1 ], !dbg !23
  %27 = phi double [ %.pre138, %for.cond7.preheader.1 ], [ %mul.1.1, %for.cond10.preheader.1 ], !dbg !18
  %28 = phi double [ %.pre137, %for.cond7.preheader.1 ], [ %36, %for.cond10.preheader.1 ], !dbg !23
  %29 = phi double [ %.pre136, %for.cond7.preheader.1 ], [ %mul.1128, %for.cond10.preheader.1 ], !dbg !18
  %indvars.iv.1 = phi i64 [ 1, %for.cond7.preheader.1 ], [ %indvars.iv.next.1, %for.cond10.preheader.1 ]
  %indvars.iv.next.1 = add nuw nsw i64 %indvars.iv.1, 1, !dbg !25
  %arrayidx16.1117 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %22, i64 %indvars.iv.1, i64 1, !dbg !26
  %30 = load double, ptr %arrayidx16.1117, align 8, !dbg !26, !tbaa !19
  %arrayidx22.1118 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv.next113.1, i64 %indvars.iv.1, i64 1, !dbg !27
  %31 = load double, ptr %arrayidx22.1118, align 8, !dbg !27, !tbaa !19
  %add23.1119 = fadd double %30, %31, !dbg !28
  %add31.1121 = fadd double %add23.1119, %29, !dbg !29
  %arrayidx38.1122 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.next.1, i64 1, !dbg !30
  %32 = load double, ptr %arrayidx38.1122, align 8, !dbg !30, !tbaa !19
  %add39.1123 = fadd double %add31.1121, %32, !dbg !31
  %arrayidx46.1124 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.1, i64 0, !dbg !32
  %33 = load double, ptr %arrayidx46.1124, align 16, !dbg !32, !tbaa !19
  %add47.1125 = fadd double %add39.1123, %33, !dbg !33
  %arrayidx54.1126 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.1, i64 2, !dbg !23
  %add55.1127 = fadd double %add47.1125, %28, !dbg !34
  %mul.1128 = fmul double %add55.1127, 1.000000e-01, !dbg !35
  %arrayidx61.1129 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.1, i64 1, !dbg !36
  store double %mul.1128, ptr %arrayidx61.1129, align 8, !dbg !37, !tbaa !19
  %arrayidx16.1.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %22, i64 %indvars.iv.1, i64 2, !dbg !26
  %34 = load double, ptr %arrayidx16.1.1, align 16, !dbg !26, !tbaa !19
  %arrayidx22.1.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv.next113.1, i64 %indvars.iv.1, i64 2, !dbg !27
  %35 = load double, ptr %arrayidx22.1.1, align 16, !dbg !27, !tbaa !19
  %add23.1.1 = fadd double %34, %35, !dbg !28
  %add31.1.1 = fadd double %add23.1.1, %27, !dbg !29
  %arrayidx38.1.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.next.1, i64 2, !dbg !30
  %36 = load double, ptr %arrayidx38.1.1, align 16, !dbg !30, !tbaa !19
  %add39.1.1 = fadd double %add31.1.1, %36, !dbg !31
  %add47.1.1 = fadd double %add39.1.1, %mul.1128, !dbg !33
  %arrayidx54.1.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.1, i64 3, !dbg !23
  %add55.1.1 = fadd double %add47.1.1, %26, !dbg !34
  %mul.1.1 = fmul double %add55.1.1, 1.000000e-01, !dbg !35
  store double %mul.1.1, ptr %arrayidx54.1126, align 16, !dbg !37, !tbaa !19
  %arrayidx16.2.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %22, i64 %indvars.iv.1, i64 3, !dbg !26
  %37 = load double, ptr %arrayidx16.2.1, align 8, !dbg !26, !tbaa !19
  %arrayidx22.2.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv.next113.1, i64 %indvars.iv.1, i64 3, !dbg !27
  %38 = load double, ptr %arrayidx22.2.1, align 8, !dbg !27, !tbaa !19
  %add23.2.1 = fadd double %37, %38, !dbg !28
  %add31.2.1 = fadd double %add23.2.1, %25, !dbg !29
  %arrayidx38.2.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.next.1, i64 3, !dbg !30
  %39 = load double, ptr %arrayidx38.2.1, align 8, !dbg !30, !tbaa !19
  %add39.2.1 = fadd double %add31.2.1, %39, !dbg !31
  %add47.2.1 = fadd double %add39.2.1, %mul.1.1, !dbg !33
  %arrayidx54.2.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.1, i64 4, !dbg !23
  %add55.2.1 = fadd double %add47.2.1, %24, !dbg !34
  %mul.2.1 = fmul double %add55.2.1, 1.000000e-01, !dbg !35
  store double %mul.2.1, ptr %arrayidx54.1.1, align 8, !dbg !37, !tbaa !19
  %arrayidx16.3.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %22, i64 %indvars.iv.1, i64 4, !dbg !26
  %40 = load double, ptr %arrayidx16.3.1, align 16, !dbg !26, !tbaa !19
  %arrayidx22.3.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv.next113.1, i64 %indvars.iv.1, i64 4, !dbg !27
  %41 = load double, ptr %arrayidx22.3.1, align 16, !dbg !27, !tbaa !19
  %add23.3.1 = fadd double %40, %41, !dbg !28
  %add31.3.1 = fadd double %add23.3.1, %23, !dbg !29
  %arrayidx38.3.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.next.1, i64 4, !dbg !30
  %42 = load double, ptr %arrayidx38.3.1, align 16, !dbg !30, !tbaa !19
  %add39.3.1 = fadd double %add31.3.1, %42, !dbg !31
  %add47.3.1 = fadd double %add39.3.1, %mul.2.1, !dbg !33
  %arrayidx54.3.1 = getelementptr inbounds [10 x [10 x [6 x double]]], ptr %array, i64 0, i64 %indvars.iv112.1, i64 %indvars.iv.1, i64 5, !dbg !23
  %43 = load double, ptr %arrayidx54.3.1, align 8, !dbg !23, !tbaa !19
  %add55.3.1 = fadd double %add47.3.1, %43, !dbg !34
  %mul.3.1 = fmul double %add55.3.1, 1.000000e-01, !dbg !35
  store double %mul.3.1, ptr %arrayidx54.2.1, align 16, !dbg !37, !tbaa !19
  %exitcond.1.not = icmp eq i64 %indvars.iv.next.1, 9, !dbg !38
  br i1 %exitcond.1.not, label %for.end64.1, label %for.cond10.preheader.1, !dbg !24, !llvm.loop !39

for.end64.1:                                      ; preds = %for.cond10.preheader.1
  %exitcond116.1.not = icmp eq i64 %indvars.iv.next113.1, 9, !dbg !42
  br i1 %exitcond116.1.not, label %for.end67.1, label %for.cond7.preheader.1, !dbg !16, !llvm.loop !43

for.end67.1:                                      ; preds = %for.end64.1
  call void @llvm.lifetime.start.p0(i64 12, ptr nonnull %array_size) #4, !dbg !45
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %array_size, ptr noundef nonnull align 4 dereferenceable(12) @__const._Z12main_kernel0PPP6globalIdES0_.array_size, i64 12, i1 false), !dbg !46
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %array_shadow) #4, !dbg !47
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(24) %array_shadow, ptr noundef nonnull align 16 dereferenceable(24) @__const._Z12main_kernel0PPP6globalIdES0_.array_shadow, i64 24, i1 false), !dbg !48
  call void @_Z9halo_commIPA10_A6_dmPA2_iEvT_T0_iPiT1_(ptr noundef nonnull %array, i64 noundef 8, i32 noundef 3, ptr noundef nonnull %array_size, ptr noundef nonnull %array_shadow), !dbg !49
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %array_shadow) #4, !dbg !50
  call void @llvm.lifetime.end.p0(i64 12, ptr nonnull %array_size) #4, !dbg !50
  call void @_Z10collect_peIPA40_A24_3bm1IdEPA10_A6_dEvT_T0_i(ptr noundef nonnull %array_bm1, ptr noundef nonnull %array, i32 noundef 600), !dbg !51
  call void @_Z7collectIPPP6globalIdEPA40_A192_3bm2IdEPA40_A24_3bm1IdEEvT_T0_T1_i(ptr noundef %_arg_array, ptr noundef nonnull %array_bm2, ptr noundef nonnull %array_bm1, i32 noundef 600), !dbg !52
  call void @llvm.lifetime.end.p0(i64 307200, ptr nonnull %array_bm1) #4, !dbg !53
  call void @llvm.lifetime.end.p0(i64 2457600, ptr nonnull %array_bm2) #4, !dbg !53
  call void @llvm.lifetime.end.p0(i64 4800, ptr nonnull %array) #4, !dbg !53
  ret void, !dbg !53
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

declare void @_Z10distributeIPA40_A24_3bm1IdEPA40_A192_3bm2IdEPPP6globalIdEEvT_T0_T1_i(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

declare void @_Z13distribute_peIPA10_A6_dPA40_A24_3bm1IdEEvT_T0_i(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

declare void @_Z9halo_commIPA10_A6_dmPA2_iEvT_T0_iPiT1_(ptr noundef, i64 noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

declare void @_Z10collect_peIPA40_A24_3bm1IdEPA10_A6_dEvT_T0_i(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

declare void @_Z7collectIPPP6globalIdEPA40_A192_3bm2IdEPA40_A24_3bm1IdEEvT_T0_T1_i(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

attributes #0 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "clang version 18.0.0 (https://github.com/llvm/llvm-project.git f5b378b0d6e516a55fceee79d97c2cbfe58e7845)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "openacc.cpp", directory: "/home/MNCL-tuna")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"clang version 18.0.0 (https://github.com/llvm/llvm-project.git f5b378b0d6e516a55fceee79d97c2cbfe58e7845)"}
!8 = distinct !DISubprogram(name: "main_kernel0", scope: !1, file: !1, line: 4, type: !9, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 9, column: 6, scope: !8)
!12 = !DILocation(line: 10, column: 5, scope: !8)
!13 = !DILocation(line: 11, column: 5, scope: !8)
!14 = !DILocation(line: 14, column: 5, scope: !8)
!15 = !DILocation(line: 15, column: 5, scope: !8)
!16 = !DILocation(line: 26, column: 21, scope: !8)
!17 = !DILocation(line: 26, column: 46, scope: !8)
!18 = !DILocation(line: 37, column: 126, scope: !8)
!19 = !{!20, !20, i64 0}
!20 = !{!"double", !21, i64 0}
!21 = !{!"omnipotent char", !22, i64 0}
!22 = !{!"Simple C++ TBAA"}
!23 = !DILocation(line: 37, column: 210, scope: !8)
!24 = !DILocation(line: 30, column: 29, scope: !8)
!25 = !DILocation(line: 30, column: 54, scope: !8)
!26 = !DILocation(line: 37, column: 71, scope: !8)
!27 = !DILocation(line: 37, column: 98, scope: !8)
!28 = !DILocation(line: 37, column: 95, scope: !8)
!29 = !DILocation(line: 37, column: 123, scope: !8)
!30 = !DILocation(line: 37, column: 154, scope: !8)
!31 = !DILocation(line: 37, column: 151, scope: !8)
!32 = !DILocation(line: 37, column: 182, scope: !8)
!33 = !DILocation(line: 37, column: 179, scope: !8)
!34 = !DILocation(line: 37, column: 207, scope: !8)
!35 = !DILocation(line: 37, column: 63, scope: !8)
!36 = !DILocation(line: 37, column: 41, scope: !8)
!37 = !DILocation(line: 37, column: 56, scope: !8)
!38 = !DILocation(line: 30, column: 44, scope: !8)
!39 = distinct !{!39, !24, !40, !41}
!40 = !DILocation(line: 40, column: 29, scope: !8)
!41 = !{!"llvm.loop.mustprogress"}
!42 = !DILocation(line: 26, column: 36, scope: !8)
!43 = distinct !{!43, !16, !44, !41}
!44 = !DILocation(line: 42, column: 21, scope: !8)
!45 = !DILocation(line: 44, column: 17, scope: !8)
!46 = !DILocation(line: 44, column: 21, scope: !8)
!47 = !DILocation(line: 45, column: 17, scope: !8)
!48 = !DILocation(line: 45, column: 21, scope: !8)
!49 = !DILocation(line: 46, column: 17, scope: !8)
!50 = !DILocation(line: 47, column: 13, scope: !8)
!51 = !DILocation(line: 51, column: 5, scope: !8)
!52 = !DILocation(line: 52, column: 5, scope: !8)
!53 = !DILocation(line: 53, column: 1, scope: !8)
