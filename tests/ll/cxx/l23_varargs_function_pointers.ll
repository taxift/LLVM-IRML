; ModuleID = 'l23_varargs_function_pointers.cpp'
source_filename = "l23_varargs_function_pointers.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.__va_list_tag = type { i32, i32, ptr, ptr }
%struct.Machine = type { ptr, i32, i32 }

$_ZN7Machine3addEi = comdat any

$_ZN7Machine3mulEi = comdat any

@.str = private unnamed_addr constant [4 x i8] c"idl\00", align 1
@ops = dso_local local_unnamed_addr global [3 x ptr] [ptr @_ZL6op_addii, ptr @_ZL6op_mulii, ptr @_ZL6op_subii], align 16

; Function Attrs: mustprogress nofree norecurse nosync nounwind uwtable
define dso_local i32 @sum_ints(i32 noundef %0, ...) local_unnamed_addr #0 !dbg !8 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #8, !dbg !11
  call void @llvm.va_start(ptr nonnull %2), !dbg !12
  %3 = icmp sgt i32 %0, 0, !dbg !13
  br i1 %3, label %4, label %40, !dbg !14

4:                                                ; preds = %1
  %5 = load i32, ptr %2, align 16
  %6 = getelementptr inbounds %struct.__va_list_tag, ptr %2, i64 0, i32 2
  %7 = getelementptr inbounds %struct.__va_list_tag, ptr %2, i64 0, i32 3
  %8 = load ptr, ptr %7, align 16
  %9 = load ptr, ptr %6, align 8
  %10 = and i32 %0, 3, !dbg !14
  %11 = icmp ult i32 %0, 4, !dbg !14
  br i1 %11, label %14, label %12, !dbg !14

12:                                               ; preds = %4
  %13 = and i32 %0, 2147483644, !dbg !14
  br label %42, !dbg !14

14:                                               ; preds = %93, %4
  %15 = phi i32 [ undef, %4 ], [ %98, %93 ]
  %16 = phi ptr [ %9, %4 ], [ %94, %93 ]
  %17 = phi i32 [ 0, %4 ], [ %98, %93 ]
  %18 = phi i32 [ %5, %4 ], [ %95, %93 ]
  %19 = icmp eq i32 %10, 0, !dbg !15
  br i1 %19, label %40, label %20, !dbg !15

20:                                               ; preds = %14, %32
  %21 = phi ptr [ %33, %32 ], [ %16, %14 ]
  %22 = phi i32 [ %37, %32 ], [ %17, %14 ]
  %23 = phi i32 [ %34, %32 ], [ %18, %14 ]
  %24 = phi i32 [ %38, %32 ], [ 0, %14 ]
  %25 = icmp ult i32 %23, 41, !dbg !15
  br i1 %25, label %28, label %26, !dbg !15

26:                                               ; preds = %20
  %27 = getelementptr i8, ptr %21, i64 8, !dbg !15
  store ptr %27, ptr %6, align 8, !dbg !15
  br label %32, !dbg !15

28:                                               ; preds = %20
  %29 = zext nneg i32 %23 to i64, !dbg !15
  %30 = getelementptr i8, ptr %8, i64 %29, !dbg !15
  %31 = add nuw nsw i32 %23, 8, !dbg !15
  store i32 %31, ptr %2, align 16, !dbg !15
  br label %32, !dbg !15

32:                                               ; preds = %28, %26
  %33 = phi ptr [ %21, %28 ], [ %27, %26 ]
  %34 = phi i32 [ %31, %28 ], [ %23, %26 ]
  %35 = phi ptr [ %30, %28 ], [ %21, %26 ], !dbg !15
  %36 = load i32, ptr %35, align 4, !dbg !15
  %37 = add nsw i32 %36, %22, !dbg !16
  %38 = add i32 %24, 1, !dbg !14
  %39 = icmp eq i32 %38, %10, !dbg !14
  br i1 %39, label %40, label %20, !dbg !14, !llvm.loop !17

40:                                               ; preds = %14, %32, %1
  %41 = phi i32 [ 0, %1 ], [ %15, %14 ], [ %37, %32 ], !dbg !19
  call void @llvm.va_end(ptr nonnull %2), !dbg !20
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #8, !dbg !21
  ret i32 %41, !dbg !22

42:                                               ; preds = %93, %12
  %43 = phi ptr [ %9, %12 ], [ %94, %93 ]
  %44 = phi i32 [ 0, %12 ], [ %98, %93 ]
  %45 = phi i32 [ %5, %12 ], [ %95, %93 ]
  %46 = phi i32 [ 0, %12 ], [ %99, %93 ]
  %47 = icmp ult i32 %45, 41, !dbg !15
  br i1 %47, label %48, label %52, !dbg !15

48:                                               ; preds = %42
  %49 = zext nneg i32 %45 to i64, !dbg !15
  %50 = getelementptr i8, ptr %8, i64 %49, !dbg !15
  %51 = add nuw nsw i32 %45, 8, !dbg !15
  store i32 %51, ptr %2, align 16, !dbg !15
  br label %54, !dbg !15

52:                                               ; preds = %42
  %53 = getelementptr i8, ptr %43, i64 8, !dbg !15
  store ptr %53, ptr %6, align 8, !dbg !15
  br label %54, !dbg !15

54:                                               ; preds = %52, %48
  %55 = phi ptr [ %43, %48 ], [ %53, %52 ]
  %56 = phi i32 [ %51, %48 ], [ %45, %52 ]
  %57 = phi ptr [ %50, %48 ], [ %43, %52 ], !dbg !15
  %58 = load i32, ptr %57, align 4, !dbg !15
  %59 = add nsw i32 %58, %44, !dbg !16
  %60 = icmp ult i32 %56, 41, !dbg !15
  br i1 %60, label %63, label %61, !dbg !15

61:                                               ; preds = %54
  %62 = getelementptr i8, ptr %55, i64 8, !dbg !15
  store ptr %62, ptr %6, align 8, !dbg !15
  br label %67, !dbg !15

63:                                               ; preds = %54
  %64 = zext nneg i32 %56 to i64, !dbg !15
  %65 = getelementptr i8, ptr %8, i64 %64, !dbg !15
  %66 = add nuw nsw i32 %56, 8, !dbg !15
  store i32 %66, ptr %2, align 16, !dbg !15
  br label %67, !dbg !15

67:                                               ; preds = %63, %61
  %68 = phi ptr [ %55, %63 ], [ %62, %61 ]
  %69 = phi i32 [ %66, %63 ], [ %56, %61 ]
  %70 = phi ptr [ %65, %63 ], [ %55, %61 ], !dbg !15
  %71 = load i32, ptr %70, align 4, !dbg !15
  %72 = add nsw i32 %71, %59, !dbg !16
  %73 = icmp ult i32 %69, 41, !dbg !15
  br i1 %73, label %76, label %74, !dbg !15

74:                                               ; preds = %67
  %75 = getelementptr i8, ptr %68, i64 8, !dbg !15
  store ptr %75, ptr %6, align 8, !dbg !15
  br label %80, !dbg !15

76:                                               ; preds = %67
  %77 = zext nneg i32 %69 to i64, !dbg !15
  %78 = getelementptr i8, ptr %8, i64 %77, !dbg !15
  %79 = add nuw nsw i32 %69, 8, !dbg !15
  store i32 %79, ptr %2, align 16, !dbg !15
  br label %80, !dbg !15

80:                                               ; preds = %76, %74
  %81 = phi ptr [ %68, %76 ], [ %75, %74 ]
  %82 = phi i32 [ %79, %76 ], [ %69, %74 ]
  %83 = phi ptr [ %78, %76 ], [ %68, %74 ], !dbg !15
  %84 = load i32, ptr %83, align 4, !dbg !15
  %85 = add nsw i32 %84, %72, !dbg !16
  %86 = icmp ult i32 %82, 41, !dbg !15
  br i1 %86, label %89, label %87, !dbg !15

87:                                               ; preds = %80
  %88 = getelementptr i8, ptr %81, i64 8, !dbg !15
  store ptr %88, ptr %6, align 8, !dbg !15
  br label %93, !dbg !15

89:                                               ; preds = %80
  %90 = zext nneg i32 %82 to i64, !dbg !15
  %91 = getelementptr i8, ptr %8, i64 %90, !dbg !15
  %92 = add nuw nsw i32 %82, 8, !dbg !15
  store i32 %92, ptr %2, align 16, !dbg !15
  br label %93, !dbg !15

93:                                               ; preds = %89, %87
  %94 = phi ptr [ %81, %89 ], [ %88, %87 ]
  %95 = phi i32 [ %92, %89 ], [ %82, %87 ]
  %96 = phi ptr [ %91, %89 ], [ %81, %87 ], !dbg !15
  %97 = load i32, ptr %96, align 4, !dbg !15
  %98 = add nsw i32 %97, %85, !dbg !16
  %99 = add i32 %46, 4, !dbg !14
  %100 = icmp eq i32 %99, %13, !dbg !14
  br i1 %100, label %14, label %42, !dbg !14, !llvm.loop !23
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start(ptr) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end(ptr) #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind uwtable
define dso_local noundef double @_Z10mixed_argsPKcz(ptr nocapture noundef readonly %0, ...) local_unnamed_addr #0 !dbg !25 {
  %2 = alloca [1 x %struct.__va_list_tag], align 16
  %3 = alloca [1 x %struct.__va_list_tag], align 16
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %2) #8, !dbg !26
  call void @llvm.lifetime.start.p0(i64 24, ptr nonnull %3) #8, !dbg !26
  call void @llvm.va_start(ptr nonnull %2), !dbg !27
  call void @llvm.va_copy(ptr nonnull %3, ptr nonnull %2), !dbg !28
  %4 = load i32, ptr %2, align 16
  %5 = getelementptr inbounds %struct.__va_list_tag, ptr %2, i64 0, i32 2
  %6 = getelementptr inbounds %struct.__va_list_tag, ptr %2, i64 0, i32 3
  %7 = load ptr, ptr %6, align 16
  %8 = getelementptr inbounds %struct.__va_list_tag, ptr %2, i64 0, i32 1
  %9 = load ptr, ptr %5, align 8
  %10 = load i32, ptr %8, align 4
  br label %11, !dbg !29

11:                                               ; preds = %65, %1
  %12 = phi i32 [ %10, %1 ], [ %66, %65 ]
  %13 = phi ptr [ %9, %1 ], [ %67, %65 ]
  %14 = phi i32 [ %4, %1 ], [ %68, %65 ]
  %15 = phi double [ 0.000000e+00, %1 ], [ %69, %65 ], !dbg !30
  %16 = phi ptr [ %0, %1 ], [ %70, %65 ], !dbg !31
  %17 = load i8, ptr %16, align 1, !dbg !32, !tbaa !33
  switch i8 %17, label %65 [
    i8 0, label %18
    i8 105, label %21
    i8 100, label %36
    i8 108, label %50
  ], !dbg !36

18:                                               ; preds = %11
  %19 = load i32, ptr %3, align 16, !dbg !37
  %20 = icmp ult i32 %19, 41, !dbg !37
  br i1 %20, label %71, label %77, !dbg !37

21:                                               ; preds = %11
  %22 = icmp ult i32 %14, 41, !dbg !38
  br i1 %22, label %23, label %27, !dbg !38

23:                                               ; preds = %21
  %24 = zext nneg i32 %14 to i64, !dbg !38
  %25 = getelementptr i8, ptr %7, i64 %24, !dbg !38
  %26 = add nuw nsw i32 %14, 8, !dbg !38
  store i32 %26, ptr %2, align 16, !dbg !38
  br label %29, !dbg !38

27:                                               ; preds = %21
  %28 = getelementptr i8, ptr %13, i64 8, !dbg !38
  store ptr %28, ptr %5, align 8, !dbg !38
  br label %29, !dbg !38

29:                                               ; preds = %27, %23
  %30 = phi ptr [ %13, %23 ], [ %28, %27 ]
  %31 = phi i32 [ %26, %23 ], [ %14, %27 ]
  %32 = phi ptr [ %25, %23 ], [ %13, %27 ], !dbg !38
  %33 = load i32, ptr %32, align 4, !dbg !38
  %34 = sitofp i32 %33 to double, !dbg !38
  %35 = fadd double %15, %34, !dbg !39
  br label %65, !dbg !40

36:                                               ; preds = %11
  %37 = icmp ult i32 %12, 161, !dbg !41
  br i1 %37, label %38, label %42, !dbg !41

38:                                               ; preds = %36
  %39 = zext nneg i32 %12 to i64, !dbg !41
  %40 = getelementptr i8, ptr %7, i64 %39, !dbg !41
  %41 = add nuw nsw i32 %12, 16, !dbg !41
  store i32 %41, ptr %8, align 4, !dbg !41
  br label %44, !dbg !41

42:                                               ; preds = %36
  %43 = getelementptr i8, ptr %13, i64 8, !dbg !41
  store ptr %43, ptr %5, align 8, !dbg !41
  br label %44, !dbg !41

44:                                               ; preds = %42, %38
  %45 = phi i32 [ %41, %38 ], [ %12, %42 ]
  %46 = phi ptr [ %13, %38 ], [ %43, %42 ]
  %47 = phi ptr [ %40, %38 ], [ %13, %42 ], !dbg !41
  %48 = load double, ptr %47, align 8, !dbg !41
  %49 = fadd double %15, %48, !dbg !42
  br label %65, !dbg !43

50:                                               ; preds = %11
  %51 = icmp ult i32 %14, 41, !dbg !44
  br i1 %51, label %52, label %56, !dbg !44

52:                                               ; preds = %50
  %53 = zext nneg i32 %14 to i64, !dbg !44
  %54 = getelementptr i8, ptr %7, i64 %53, !dbg !44
  %55 = add nuw nsw i32 %14, 8, !dbg !44
  store i32 %55, ptr %2, align 16, !dbg !44
  br label %58, !dbg !44

56:                                               ; preds = %50
  %57 = getelementptr i8, ptr %13, i64 8, !dbg !44
  store ptr %57, ptr %5, align 8, !dbg !44
  br label %58, !dbg !44

58:                                               ; preds = %56, %52
  %59 = phi ptr [ %13, %52 ], [ %57, %56 ]
  %60 = phi i32 [ %55, %52 ], [ %14, %56 ]
  %61 = phi ptr [ %54, %52 ], [ %13, %56 ], !dbg !44
  %62 = load i64, ptr %61, align 8, !dbg !44
  %63 = sitofp i64 %62 to double, !dbg !44
  %64 = fadd double %15, %63, !dbg !45
  br label %65, !dbg !46

65:                                               ; preds = %11, %29, %58, %44
  %66 = phi i32 [ %12, %29 ], [ %45, %44 ], [ %12, %58 ], [ %12, %11 ]
  %67 = phi ptr [ %30, %29 ], [ %46, %44 ], [ %59, %58 ], [ %13, %11 ]
  %68 = phi i32 [ %31, %29 ], [ %14, %44 ], [ %60, %58 ], [ %14, %11 ]
  %69 = phi double [ %35, %29 ], [ %49, %44 ], [ %64, %58 ], [ %15, %11 ], !dbg !30
  %70 = getelementptr inbounds i8, ptr %16, i64 1, !dbg !47
  br label %11, !dbg !36, !llvm.loop !48

71:                                               ; preds = %18
  %72 = getelementptr inbounds %struct.__va_list_tag, ptr %3, i64 0, i32 3, !dbg !37
  %73 = load ptr, ptr %72, align 16, !dbg !37
  %74 = zext nneg i32 %19 to i64, !dbg !37
  %75 = getelementptr i8, ptr %73, i64 %74, !dbg !37
  %76 = add nuw nsw i32 %19, 8, !dbg !37
  store i32 %76, ptr %3, align 16, !dbg !37
  br label %81, !dbg !37

77:                                               ; preds = %18
  %78 = getelementptr inbounds %struct.__va_list_tag, ptr %3, i64 0, i32 2, !dbg !37
  %79 = load ptr, ptr %78, align 8, !dbg !37
  %80 = getelementptr i8, ptr %79, i64 8, !dbg !37
  store ptr %80, ptr %78, align 8, !dbg !37
  br label %81, !dbg !37

81:                                               ; preds = %77, %71
  %82 = phi ptr [ %75, %71 ], [ %79, %77 ], !dbg !37
  %83 = load i32, ptr %82, align 4, !dbg !37
  %84 = sitofp i32 %83 to double, !dbg !37
  %85 = call double @llvm.fmuladd.f64(double %84, double 0.000000e+00, double %15), !dbg !50
  call void @llvm.va_end(ptr nonnull %3), !dbg !51
  call void @llvm.va_end(ptr nonnull %2), !dbg !52
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %3) #8, !dbg !53
  call void @llvm.lifetime.end.p0(i64 24, ptr nonnull %2) #8, !dbg !53
  ret double %85, !dbg !54
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_copy(ptr, ptr) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #3

; Function Attrs: mustprogress nofree norecurse nosync nounwind uwtable
define dso_local noundef i32 @_Z12call_varargsv() local_unnamed_addr #0 !dbg !55 {
  %1 = tail call i32 (i32, ...) @sum_ints(i32 noundef 4, i32 noundef 1, i32 noundef 2, i32 noundef 3, i32 noundef 4), !dbg !56
  %2 = tail call noundef double (ptr, ...) @_Z10mixed_argsPKcz(ptr noundef nonnull @.str, i32 noundef 1, double noundef 2.500000e+00, i64 noundef 3), !dbg !57
  %3 = fptosi double %2 to i32, !dbg !57
  %4 = add nsw i32 %1, %3, !dbg !58
  ret i32 %4, !dbg !59
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef i32 @_ZL6op_addii(i32 noundef %0, i32 noundef %1) #4 !dbg !60 {
  %3 = add nsw i32 %1, %0, !dbg !61
  ret i32 %3, !dbg !62
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef i32 @_ZL6op_mulii(i32 noundef %0, i32 noundef %1) #4 !dbg !63 {
  %3 = mul nsw i32 %1, %0, !dbg !64
  ret i32 %3, !dbg !65
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define internal noundef i32 @_ZL6op_subii(i32 noundef %0, i32 noundef %1) #4 !dbg !66 {
  %3 = sub nsw i32 %0, %1, !dbg !67
  ret i32 %3, !dbg !68
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z8apply_opiii(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #5 !dbg !69 {
  %4 = srem i32 %0, 3, !dbg !70
  %5 = sext i32 %4 to i64, !dbg !71
  %6 = getelementptr inbounds [3 x ptr], ptr @ops, i64 0, i64 %5, !dbg !71
  %7 = load ptr, ptr %6, align 8, !dbg !71, !tbaa !72
  %8 = tail call noundef i32 %7(i32 noundef %1, i32 noundef %2), !dbg !71
  ret i32 %8, !dbg !74
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z4foldPFiiiEPKiii(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #5 !dbg !75 {
  %5 = icmp sgt i32 %2, 0, !dbg !76
  br i1 %5, label %6, label %8, !dbg !77

6:                                                ; preds = %4
  %7 = zext nneg i32 %2 to i64, !dbg !76
  br label %10, !dbg !77

8:                                                ; preds = %10, %4
  %9 = phi i32 [ %3, %4 ], [ %15, %10 ]
  ret i32 %9, !dbg !78

10:                                               ; preds = %6, %10
  %11 = phi i64 [ 0, %6 ], [ %16, %10 ]
  %12 = phi i32 [ %3, %6 ], [ %15, %10 ]
  %13 = getelementptr inbounds i32, ptr %1, i64 %11, !dbg !79
  %14 = load i32, ptr %13, align 4, !dbg !79, !tbaa !80
  %15 = tail call noundef i32 %0(i32 noundef %12, i32 noundef %14), !dbg !82
  %16 = add nuw nsw i64 %11, 1, !dbg !83
  %17 = icmp eq i64 %16, %7, !dbg !76
  br i1 %17, label %8, label %10, !dbg !77, !llvm.loop !84
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i32 @_Z11run_programR7MachinePKMS_FviEPKii(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr nocapture noundef readonly %1, ptr nocapture noundef readonly %2, i32 noundef %3) local_unnamed_addr #5 !dbg !86 {
  %5 = icmp sgt i32 %3, 0, !dbg !87
  br i1 %5, label %6, label %8, !dbg !88

6:                                                ; preds = %4
  %7 = zext nneg i32 %3 to i64, !dbg !87
  br label %11, !dbg !88

8:                                                ; preds = %27, %4
  %9 = getelementptr inbounds %struct.Machine, ptr %0, i64 0, i32 1, !dbg !89
  %10 = load i32, ptr %9, align 8, !dbg !89, !tbaa !90
  ret i32 %10, !dbg !92

11:                                               ; preds = %6, %27
  %12 = phi i64 [ 0, %6 ], [ %31, %27 ]
  %13 = getelementptr inbounds { i64, i64 }, ptr %1, i64 %12, !dbg !93
  %14 = load i64, ptr %13, align 8, !dbg !93, !tbaa !33
  %15 = getelementptr inbounds { i64, i64 }, ptr %1, i64 %12, i32 1, !dbg !93
  %16 = load i64, ptr %15, align 8, !dbg !93, !tbaa !33
  %17 = getelementptr inbounds i8, ptr %0, i64 %16, !dbg !94
  %18 = and i64 %14, 1, !dbg !94
  %19 = icmp eq i64 %18, 0, !dbg !94
  br i1 %19, label %25, label %20, !dbg !94

20:                                               ; preds = %11
  %21 = load ptr, ptr %17, align 8, !dbg !94, !tbaa !95
  %22 = getelementptr i8, ptr %21, i64 %14, !dbg !94
  %23 = getelementptr i8, ptr %22, i64 -1, !dbg !94
  %24 = load ptr, ptr %23, align 8, !dbg !94, !nosanitize !10
  br label %27, !dbg !94

25:                                               ; preds = %11
  %26 = inttoptr i64 %14 to ptr, !dbg !94
  br label %27, !dbg !94

27:                                               ; preds = %25, %20
  %28 = phi ptr [ %24, %20 ], [ %26, %25 ], !dbg !94
  %29 = getelementptr inbounds i32, ptr %2, i64 %12, !dbg !97
  %30 = load i32, ptr %29, align 4, !dbg !97, !tbaa !80
  tail call void %28(ptr noundef nonnull align 8 dereferenceable(16) %17, i32 noundef %30), !dbg !94
  %31 = add nuw nsw i64 %12, 1, !dbg !98
  %32 = icmp eq i64 %31, %7, !dbg !87
  br i1 %32, label %8, label %11, !dbg !88, !llvm.loop !99
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local { i64, i64 } @_Z11pick_actioni(i32 noundef %0) local_unnamed_addr #4 !dbg !101 {
  %2 = icmp eq i32 %0, 0, !dbg !102
  %3 = icmp eq i32 %0, 1, !dbg !103
  %4 = select i1 %3, { i64, i64 } { i64 ptrtoint (ptr @_ZN7Machine3mulEi to i64), i64 0 }, { i64, i64 } { i64 1, i64 0 }, !dbg !103
  %5 = select i1 %2, { i64, i64 } { i64 ptrtoint (ptr @_ZN7Machine3addEi to i64), i64 0 }, { i64, i64 } %4, !dbg !103
  ret { i64, i64 } %5, !dbg !104
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN7Machine3addEi(ptr noundef nonnull align 8 dereferenceable(16) %0, i32 noundef %1) #6 comdat align 2 !dbg !105 {
  %3 = getelementptr inbounds %struct.Machine, ptr %0, i64 0, i32 1, !dbg !106
  %4 = load i32, ptr %3, align 8, !dbg !107, !tbaa !90
  %5 = add nsw i32 %4, %1, !dbg !107
  store i32 %5, ptr %3, align 8, !dbg !107, !tbaa !90
  ret void, !dbg !108
}

; Function Attrs: mustprogress nounwind uwtable
define linkonce_odr dso_local void @_ZN7Machine3mulEi(ptr noundef nonnull align 8 dereferenceable(16) %0, i32 noundef %1) #6 comdat align 2 !dbg !109 {
  %3 = getelementptr inbounds %struct.Machine, ptr %0, i64 0, i32 1, !dbg !110
  %4 = load i32, ptr %3, align 8, !dbg !111, !tbaa !90
  %5 = mul nsw i32 %4, %1, !dbg !111
  store i32 %5, ptr %3, align 8, !dbg !111, !tbaa !90
  ret void, !dbg !112
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef i32 @_Z11read_memberPK7MachineMS_i(ptr nocapture noundef readonly %0, i64 %1) local_unnamed_addr #7 !dbg !113 {
  %3 = getelementptr inbounds i8, ptr %0, i64 %1, !dbg !114
  %4 = load i32, ptr %3, align 4, !dbg !114, !tbaa !80
  ret i32 %4, !dbg !115
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z10pick_fieldb(i1 noundef zeroext %0) local_unnamed_addr #4 !dbg !116 {
  %2 = select i1 %0, i64 12, i64 8, !dbg !117
  ret i64 %2, !dbg !118
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { mustprogress nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "l23_varargs_function_pointers.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "sum_ints", scope: !1, file: !1, line: 4, type: !9, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 5, column: 3, scope: !8)
!12 = !DILocation(line: 6, column: 3, scope: !8)
!13 = !DILocation(line: 8, column: 21, scope: !8)
!14 = !DILocation(line: 8, column: 3, scope: !8)
!15 = !DILocation(line: 8, column: 40, scope: !8)
!16 = !DILocation(line: 8, column: 37, scope: !8)
!17 = distinct !{!17, !18}
!18 = !{!"llvm.loop.unroll.disable"}
!19 = !DILocation(line: 0, scope: !8)
!20 = !DILocation(line: 9, column: 3, scope: !8)
!21 = !DILocation(line: 11, column: 1, scope: !8)
!22 = !DILocation(line: 10, column: 3, scope: !8)
!23 = distinct !{!23, !14, !15, !24}
!24 = !{!"llvm.loop.mustprogress"}
!25 = distinct !DISubprogram(name: "mixed_args", scope: !1, file: !1, line: 13, type: !9, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!26 = !DILocation(line: 14, column: 3, scope: !25)
!27 = !DILocation(line: 15, column: 3, scope: !25)
!28 = !DILocation(line: 16, column: 3, scope: !25)
!29 = !DILocation(line: 18, column: 8, scope: !25)
!30 = !DILocation(line: 0, scope: !25)
!31 = !DILocation(line: 18, scope: !25)
!32 = !DILocation(line: 18, column: 29, scope: !25)
!33 = !{!34, !34, i64 0}
!34 = !{!"omnipotent char", !35, i64 0}
!35 = !{!"Simple C++ TBAA"}
!36 = !DILocation(line: 18, column: 3, scope: !25)
!37 = !DILocation(line: 23, column: 12, scope: !25)
!38 = !DILocation(line: 19, column: 29, scope: !25)
!39 = !DILocation(line: 19, column: 26, scope: !25)
!40 = !DILocation(line: 19, column: 20, scope: !25)
!41 = !DILocation(line: 20, column: 34, scope: !25)
!42 = !DILocation(line: 20, column: 31, scope: !25)
!43 = !DILocation(line: 20, column: 25, scope: !25)
!44 = !DILocation(line: 21, column: 42, scope: !25)
!45 = !DILocation(line: 21, column: 31, scope: !25)
!46 = !DILocation(line: 21, column: 25, scope: !25)
!47 = !DILocation(line: 18, column: 33, scope: !25)
!48 = distinct !{!48, !36, !49, !24}
!49 = !DILocation(line: 22, column: 3, scope: !25)
!50 = !DILocation(line: 23, column: 9, scope: !25)
!51 = !DILocation(line: 24, column: 3, scope: !25)
!52 = !DILocation(line: 25, column: 3, scope: !25)
!53 = !DILocation(line: 27, column: 1, scope: !25)
!54 = !DILocation(line: 26, column: 3, scope: !25)
!55 = distinct !DISubprogram(name: "call_varargs", scope: !1, file: !1, line: 29, type: !9, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!56 = !DILocation(line: 29, column: 29, scope: !55)
!57 = !DILocation(line: 29, column: 60, scope: !55)
!58 = !DILocation(line: 29, column: 53, scope: !55)
!59 = !DILocation(line: 29, column: 22, scope: !55)
!60 = distinct !DISubprogram(name: "op_add", scope: !1, file: !1, line: 32, type: !9, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!61 = !DILocation(line: 32, column: 44, scope: !60)
!62 = !DILocation(line: 32, column: 35, scope: !60)
!63 = distinct !DISubprogram(name: "op_mul", scope: !1, file: !1, line: 33, type: !9, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!64 = !DILocation(line: 33, column: 44, scope: !63)
!65 = !DILocation(line: 33, column: 35, scope: !63)
!66 = distinct !DISubprogram(name: "op_sub", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!67 = !DILocation(line: 34, column: 44, scope: !66)
!68 = !DILocation(line: 34, column: 35, scope: !66)
!69 = distinct !DISubprogram(name: "apply_op", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!70 = !DILocation(line: 37, column: 58, scope: !69)
!71 = !DILocation(line: 37, column: 48, scope: !69)
!72 = !{!73, !73, i64 0}
!73 = !{!"any pointer", !34, i64 0}
!74 = !DILocation(line: 37, column: 41, scope: !69)
!75 = distinct !DISubprogram(name: "fold", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!76 = !DILocation(line: 38, column: 70, scope: !75)
!77 = !DILocation(line: 38, column: 52, scope: !75)
!78 = !DILocation(line: 38, column: 102, scope: !75)
!79 = !DILocation(line: 38, column: 95, scope: !75)
!80 = !{!81, !81, i64 0}
!81 = !{!"int", !34, i64 0}
!82 = !DILocation(line: 38, column: 87, scope: !75)
!83 = !DILocation(line: 38, column: 75, scope: !75)
!84 = distinct !{!84, !77, !85, !24}
!85 = !DILocation(line: 38, column: 99, scope: !75)
!86 = distinct !DISubprogram(name: "run_program", scope: !1, file: !1, line: 50, type: !9, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = !DILocation(line: 51, column: 21, scope: !86)
!88 = !DILocation(line: 51, column: 3, scope: !86)
!89 = !DILocation(line: 52, column: 12, scope: !86)
!90 = !{!91, !81, i64 8}
!91 = !{!"_ZTS7Machine", !81, i64 8, !81, i64 12}
!92 = !DILocation(line: 52, column: 3, scope: !86)
!93 = !DILocation(line: 51, column: 35, scope: !86)
!94 = !DILocation(line: 51, column: 31, scope: !86)
!95 = !{!96, !96, i64 0}
!96 = !{!"vtable pointer", !35, i64 0}
!97 = !DILocation(line: 51, column: 44, scope: !86)
!98 = !DILocation(line: 51, column: 26, scope: !86)
!99 = distinct !{!99, !88, !100, !24}
!100 = !DILocation(line: 51, column: 51, scope: !86)
!101 = distinct !DISubprogram(name: "pick_action", scope: !1, file: !1, line: 54, type: !9, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!102 = !DILocation(line: 54, column: 38, scope: !101)
!103 = !DILocation(line: 54, column: 36, scope: !101)
!104 = !DILocation(line: 54, column: 29, scope: !101)
!105 = distinct !DISubprogram(name: "add", scope: !1, file: !1, line: 43, type: !9, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!106 = !DILocation(line: 43, column: 21, scope: !105)
!107 = !DILocation(line: 43, column: 25, scope: !105)
!108 = !DILocation(line: 43, column: 31, scope: !105)
!109 = distinct !DISubprogram(name: "mul", scope: !1, file: !1, line: 44, type: !9, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!110 = !DILocation(line: 44, column: 21, scope: !109)
!111 = !DILocation(line: 44, column: 25, scope: !109)
!112 = !DILocation(line: 44, column: 31, scope: !109)
!113 = distinct !DISubprogram(name: "read_member", scope: !1, file: !1, line: 55, type: !9, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!114 = !DILocation(line: 55, column: 66, scope: !113)
!115 = !DILocation(line: 55, column: 58, scope: !113)
!116 = distinct !DISubprogram(name: "pick_field", scope: !1, file: !1, line: 56, type: !9, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!117 = !DILocation(line: 56, column: 43, scope: !116)
!118 = !DILocation(line: 56, column: 36, scope: !116)
