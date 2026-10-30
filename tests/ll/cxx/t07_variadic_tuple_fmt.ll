; ModuleID = 't07_variadic_tuple_fmt.cpp'
source_filename = "t07_variadic_tuple_fmt.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

$_Z9format_toIdJPKcclEEmPcmS1_T_DpT0_ = comdat any

$_Z9format_toIcJlEEmPcmPKcT_DpT0_ = comdat any

@.str = private unnamed_addr constant [25 x i8] c"a={} b={} s={} c={} l={}\00", align 1
@.str.1 = private unnamed_addr constant [3 x i8] c"%d\00", align 1
@.str.2 = private unnamed_addr constant [3 x i8] c"%g\00", align 1
@.str.3 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.4 = private unnamed_addr constant [3 x i8] c"%c\00", align 1
@.str.5 = private unnamed_addr constant [4 x i8] c"%ld\00", align 1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @_Z13t07_tuple_sumv() local_unnamed_addr #0 !dbg !8 {
  ret i32 325, !dbg !11
}

; Function Attrs: mustprogress uwtable
define dso_local noundef i64 @_Z10t07_formatPcmidPKc(ptr noundef %0, i64 noundef %1, i32 noundef %2, double noundef %3, ptr noundef %4) local_unnamed_addr #1 !dbg !12 {
  %6 = icmp ugt i64 %1, 1, !dbg !13
  br i1 %6, label %7, label %27, !dbg !16

7:                                                ; preds = %5
  %8 = add i64 %1, -2, !dbg !16
  store i8 97, ptr %0, align 1, !dbg !17, !tbaa !18
  %9 = icmp eq i64 %8, 0, !dbg !13
  br i1 %9, label %29, label %10, !dbg !16, !llvm.loop !21

10:                                               ; preds = %7
  %11 = getelementptr inbounds i8, ptr %0, i64 1, !dbg !24
  store i8 61, ptr %11, align 1, !dbg !17, !tbaa !18
  %12 = icmp eq i64 %8, 1, !dbg !13
  br i1 %12, label %29, label %13, !dbg !16, !llvm.loop !21

13:                                               ; preds = %10
  %14 = getelementptr inbounds i8, ptr %0, i64 2, !dbg !25
  %15 = add i64 %1, -2, !dbg !26
  %16 = tail call noundef i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %14, i64 noundef %15, ptr noundef nonnull @.str.1, i32 noundef %2) #4, !dbg !27
  %17 = tail call i32 @llvm.smax.i32(i32 %16, i32 0), !dbg !30
  %18 = add nuw i32 %17, 2, !dbg !31
  %19 = zext i32 %18 to i64, !dbg !31
  %20 = icmp ult i64 %19, %1, !dbg !32
  %21 = add i64 %1, -1
  %22 = select i1 %20, i64 %19, i64 %21, !dbg !33
  %23 = getelementptr inbounds i8, ptr %0, i64 %22, !dbg !34
  %24 = sub i64 %1, %22, !dbg !35
  %25 = tail call noundef i64 @_Z9format_toIdJPKcclEEmPcmS1_T_DpT0_(ptr noundef nonnull %23, i64 noundef %24, ptr noundef nonnull getelementptr inbounds ([25 x i8], ptr @.str, i64 0, i64 4), double noundef %3, ptr noundef %4, i8 noundef signext 120, i64 noundef 42), !dbg !36
  %26 = add i64 %22, %25, !dbg !37
  br label %32

27:                                               ; preds = %5
  %28 = icmp eq i64 %1, 0, !dbg !38
  br i1 %28, label %32, label %29, !dbg !38

29:                                               ; preds = %7, %10, %27
  %30 = phi i64 [ 0, %27 ], [ 1, %7 ], [ 2, %10 ]
  %31 = getelementptr inbounds i8, ptr %0, i64 %30, !dbg !39
  store i8 0, ptr %31, align 1, !dbg !40, !tbaa !18
  br label %32, !dbg !39

32:                                               ; preds = %13, %27, %29
  %33 = phi i64 [ %26, %13 ], [ %30, %29 ], [ 0, %27 ], !dbg !41
  ret i64 %33, !dbg !42
}

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i64 @_Z9format_toIdJPKcclEEmPcmS1_T_DpT0_(ptr noundef %0, i64 noundef %1, ptr noundef %2, double noundef %3, ptr noundef %4, i8 noundef signext %5, i64 noundef %6) local_unnamed_addr #1 comdat !dbg !43 {
  %8 = load i8, ptr %2, align 1, !dbg !44, !tbaa !18
  %9 = icmp ne i8 %8, 0, !dbg !44
  %10 = icmp ugt i64 %1, 1, !dbg !45
  %11 = and i1 %9, %10, !dbg !45
  br i1 %11, label %12, label %86, !dbg !46

12:                                               ; preds = %7, %78
  %13 = phi i64 [ %83, %78 ], [ 1, %7 ]
  %14 = phi i8 [ %81, %78 ], [ %8, %7 ]
  %15 = phi i64 [ %13, %78 ], [ 0, %7 ]
  %16 = phi ptr [ %79, %78 ], [ %2, %7 ]
  %17 = icmp eq i8 %14, 123, !dbg !47
  br i1 %17, label %18, label %78, !dbg !48

18:                                               ; preds = %12
  %19 = getelementptr inbounds i8, ptr %16, i64 1, !dbg !49
  %20 = load i8, ptr %19, align 1, !dbg !49, !tbaa !18
  %21 = icmp eq i8 %20, 125, !dbg !50
  br i1 %21, label %22, label %78, !dbg !51

22:                                               ; preds = %18
  %23 = getelementptr inbounds i8, ptr %0, i64 %15, !dbg !52
  %24 = sub i64 %1, %15, !dbg !53
  %25 = tail call noundef i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %23, i64 noundef %24, ptr noundef nonnull @.str.2, double noundef %3) #4, !dbg !54
  %26 = tail call i32 @llvm.smax.i32(i32 %25, i32 0), !dbg !57
  %27 = zext nneg i32 %26 to i64, !dbg !57
  %28 = add i64 %15, %27, !dbg !58
  %29 = icmp ult i64 %28, %1, !dbg !59
  %30 = add i64 %1, -1
  %31 = select i1 %29, i64 %28, i64 %30, !dbg !60
  %32 = getelementptr inbounds i8, ptr %0, i64 %31, !dbg !61
  %33 = sub i64 %1, %31, !dbg !62
  %34 = getelementptr inbounds i8, ptr %16, i64 2, !dbg !63
  %35 = load i8, ptr %34, align 1, !dbg !64, !tbaa !18
  %36 = icmp ne i8 %35, 0, !dbg !64
  %37 = icmp ugt i64 %33, 1, !dbg !67
  %38 = and i1 %36, %37, !dbg !67
  br i1 %38, label %39, label %72, !dbg !68

39:                                               ; preds = %22, %64
  %40 = phi i64 [ %69, %64 ], [ 1, %22 ]
  %41 = phi i8 [ %67, %64 ], [ %35, %22 ]
  %42 = phi i64 [ %40, %64 ], [ 0, %22 ]
  %43 = phi ptr [ %65, %64 ], [ %34, %22 ]
  %44 = icmp eq i8 %41, 123, !dbg !69
  br i1 %44, label %45, label %64, !dbg !70

45:                                               ; preds = %39
  %46 = getelementptr inbounds i8, ptr %43, i64 1, !dbg !71
  %47 = load i8, ptr %46, align 1, !dbg !71, !tbaa !18
  %48 = icmp eq i8 %47, 125, !dbg !72
  br i1 %48, label %49, label %64, !dbg !73

49:                                               ; preds = %45
  %50 = getelementptr inbounds i8, ptr %32, i64 %42, !dbg !74
  %51 = sub i64 %33, %42, !dbg !75
  %52 = tail call noundef i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %50, i64 noundef %51, ptr noundef nonnull @.str.3, ptr noundef %4) #4, !dbg !76
  %53 = tail call i32 @llvm.smax.i32(i32 %52, i32 0), !dbg !79
  %54 = zext nneg i32 %53 to i64, !dbg !79
  %55 = add i64 %42, %54, !dbg !80
  %56 = icmp ult i64 %55, %33, !dbg !81
  %57 = add i64 %33, -1
  %58 = select i1 %56, i64 %55, i64 %57, !dbg !82
  %59 = getelementptr inbounds i8, ptr %32, i64 %58, !dbg !83
  %60 = sub i64 %33, %58, !dbg !84
  %61 = getelementptr inbounds i8, ptr %43, i64 2, !dbg !85
  %62 = tail call noundef i64 @_Z9format_toIcJlEEmPcmPKcT_DpT0_(ptr noundef %59, i64 noundef %60, ptr noundef nonnull %61, i8 noundef signext %5, i64 noundef %6), !dbg !86
  %63 = add i64 %58, %62, !dbg !87
  br label %75

64:                                               ; preds = %45, %39
  %65 = getelementptr inbounds i8, ptr %43, i64 1, !dbg !88
  %66 = getelementptr inbounds i8, ptr %32, i64 %42, !dbg !89
  store i8 %41, ptr %66, align 1, !dbg !90, !tbaa !18
  %67 = load i8, ptr %65, align 1, !dbg !64, !tbaa !18
  %68 = icmp ne i8 %67, 0, !dbg !64
  %69 = add nuw i64 %40, 1, !dbg !67
  %70 = icmp ult i64 %69, %33, !dbg !67
  %71 = select i1 %68, i1 %70, i1 false, !dbg !67
  br i1 %71, label %39, label %72, !dbg !68, !llvm.loop !91

72:                                               ; preds = %64, %22
  %73 = phi i64 [ 0, %22 ], [ %40, %64 ]
  %74 = getelementptr inbounds i8, ptr %32, i64 %73, !dbg !93
  store i8 0, ptr %74, align 1, !dbg !94, !tbaa !18
  br label %75, !dbg !93

75:                                               ; preds = %49, %72
  %76 = phi i64 [ %63, %49 ], [ %73, %72 ], !dbg !95
  %77 = add i64 %76, %31, !dbg !96
  br label %91

78:                                               ; preds = %18, %12
  %79 = getelementptr inbounds i8, ptr %16, i64 1, !dbg !97
  %80 = getelementptr inbounds i8, ptr %0, i64 %15, !dbg !98
  store i8 %14, ptr %80, align 1, !dbg !99, !tbaa !18
  %81 = load i8, ptr %79, align 1, !dbg !44, !tbaa !18
  %82 = icmp ne i8 %81, 0, !dbg !44
  %83 = add nuw i64 %13, 1, !dbg !45
  %84 = icmp ult i64 %83, %1, !dbg !45
  %85 = select i1 %82, i1 %84, i1 false, !dbg !45
  br i1 %85, label %12, label %88, !dbg !46, !llvm.loop !100

86:                                               ; preds = %7
  %87 = icmp eq i64 %1, 0, !dbg !102
  br i1 %87, label %91, label %88, !dbg !102

88:                                               ; preds = %78, %86
  %89 = phi i64 [ 0, %86 ], [ %13, %78 ]
  %90 = getelementptr inbounds i8, ptr %0, i64 %89, !dbg !103
  store i8 0, ptr %90, align 1, !dbg !104, !tbaa !18
  br label %91, !dbg !103

91:                                               ; preds = %86, %88, %75
  %92 = phi i64 [ %77, %75 ], [ %89, %88 ], [ 0, %86 ], !dbg !105
  ret i64 %92, !dbg !106
}

; Function Attrs: nofree nounwind
declare noundef i32 @snprintf(ptr noalias nocapture noundef writeonly, i64 noundef, ptr nocapture noundef readonly, ...) local_unnamed_addr #2

; Function Attrs: mustprogress uwtable
define linkonce_odr dso_local noundef i64 @_Z9format_toIcJlEEmPcmPKcT_DpT0_(ptr noundef %0, i64 noundef %1, ptr noundef %2, i8 noundef signext %3, i64 noundef %4) local_unnamed_addr #1 comdat !dbg !107 {
  %6 = load i8, ptr %2, align 1, !dbg !108, !tbaa !18
  %7 = icmp ne i8 %6, 0, !dbg !108
  %8 = icmp ugt i64 %1, 1, !dbg !109
  %9 = and i1 %7, %8, !dbg !109
  br i1 %9, label %10, label %103, !dbg !110

10:                                               ; preds = %5, %95
  %11 = phi i64 [ %100, %95 ], [ 1, %5 ]
  %12 = phi i8 [ %98, %95 ], [ %6, %5 ]
  %13 = phi i64 [ %11, %95 ], [ 0, %5 ]
  %14 = phi ptr [ %96, %95 ], [ %2, %5 ]
  %15 = icmp eq i8 %12, 123, !dbg !111
  br i1 %15, label %16, label %95, !dbg !112

16:                                               ; preds = %10
  %17 = getelementptr inbounds i8, ptr %14, i64 1, !dbg !113
  %18 = load i8, ptr %17, align 1, !dbg !113, !tbaa !18
  %19 = icmp eq i8 %18, 125, !dbg !114
  br i1 %19, label %20, label %95, !dbg !115

20:                                               ; preds = %16
  %21 = getelementptr inbounds i8, ptr %0, i64 %13, !dbg !116
  %22 = sub i64 %1, %13, !dbg !117
  %23 = sext i8 %3 to i32, !dbg !118
  %24 = tail call noundef i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %21, i64 noundef %22, ptr noundef nonnull @.str.4, i32 noundef %23) #4, !dbg !121
  %25 = tail call i32 @llvm.smax.i32(i32 %24, i32 0), !dbg !122
  %26 = zext nneg i32 %25 to i64, !dbg !122
  %27 = add i64 %13, %26, !dbg !123
  %28 = icmp ult i64 %27, %1, !dbg !124
  %29 = add i64 %1, -1
  %30 = select i1 %28, i64 %27, i64 %29, !dbg !125
  %31 = getelementptr inbounds i8, ptr %0, i64 %30, !dbg !126
  %32 = sub i64 %1, %30, !dbg !127
  %33 = getelementptr inbounds i8, ptr %14, i64 2, !dbg !128
  %34 = load i8, ptr %33, align 1, !dbg !129, !tbaa !18
  %35 = icmp ne i8 %34, 0, !dbg !129
  %36 = icmp ugt i64 %32, 1, !dbg !132
  %37 = and i1 %35, %36, !dbg !132
  br i1 %37, label %38, label %89, !dbg !133

38:                                               ; preds = %20, %81
  %39 = phi i64 [ %86, %81 ], [ 1, %20 ]
  %40 = phi i8 [ %84, %81 ], [ %34, %20 ]
  %41 = phi i64 [ %39, %81 ], [ 0, %20 ]
  %42 = phi ptr [ %82, %81 ], [ %33, %20 ]
  %43 = icmp eq i8 %40, 123, !dbg !134
  br i1 %43, label %44, label %81, !dbg !135

44:                                               ; preds = %38
  %45 = getelementptr inbounds i8, ptr %42, i64 1, !dbg !136
  %46 = load i8, ptr %45, align 1, !dbg !136, !tbaa !18
  %47 = icmp eq i8 %46, 125, !dbg !137
  br i1 %47, label %48, label %81, !dbg !138

48:                                               ; preds = %44
  %49 = getelementptr inbounds i8, ptr %31, i64 %41, !dbg !139
  %50 = sub i64 %32, %41, !dbg !140
  %51 = tail call noundef i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %49, i64 noundef %50, ptr noundef nonnull @.str.5, i64 noundef %4) #4, !dbg !141
  %52 = tail call i32 @llvm.smax.i32(i32 %51, i32 0), !dbg !144
  %53 = zext nneg i32 %52 to i64, !dbg !144
  %54 = add i64 %41, %53, !dbg !145
  %55 = icmp ult i64 %54, %32, !dbg !146
  %56 = add i64 %32, -1
  %57 = select i1 %55, i64 %54, i64 %56, !dbg !147
  %58 = getelementptr inbounds i8, ptr %31, i64 %57, !dbg !148
  %59 = sub i64 %32, %57, !dbg !149
  %60 = getelementptr inbounds i8, ptr %42, i64 2, !dbg !150
  %61 = load i8, ptr %60, align 1, !dbg !151, !tbaa !18
  %62 = icmp ne i8 %61, 0, !dbg !151
  %63 = icmp ugt i64 %59, 1, !dbg !154
  %64 = and i1 %62, %63, !dbg !154
  br i1 %64, label %65, label %77, !dbg !155

65:                                               ; preds = %48, %65
  %66 = phi i64 [ %74, %65 ], [ 1, %48 ]
  %67 = phi i8 [ %72, %65 ], [ %61, %48 ]
  %68 = phi i64 [ %66, %65 ], [ 0, %48 ]
  %69 = phi ptr [ %70, %65 ], [ %60, %48 ]
  %70 = getelementptr inbounds i8, ptr %69, i64 1, !dbg !156
  %71 = getelementptr inbounds i8, ptr %58, i64 %68, !dbg !157
  store i8 %67, ptr %71, align 1, !dbg !158, !tbaa !18
  %72 = load i8, ptr %70, align 1, !dbg !151, !tbaa !18
  %73 = icmp ne i8 %72, 0, !dbg !151
  %74 = add nuw i64 %66, 1, !dbg !154
  %75 = icmp ult i64 %74, %59, !dbg !154
  %76 = select i1 %73, i1 %75, i1 false, !dbg !154
  br i1 %76, label %65, label %77, !dbg !155, !llvm.loop !159

77:                                               ; preds = %65, %48
  %78 = phi i64 [ 0, %48 ], [ %66, %65 ]
  %79 = getelementptr inbounds i8, ptr %58, i64 %78, !dbg !160
  store i8 0, ptr %79, align 1, !dbg !161, !tbaa !18
  %80 = add i64 %78, %57, !dbg !162
  br label %92

81:                                               ; preds = %44, %38
  %82 = getelementptr inbounds i8, ptr %42, i64 1, !dbg !163
  %83 = getelementptr inbounds i8, ptr %31, i64 %41, !dbg !164
  store i8 %40, ptr %83, align 1, !dbg !165, !tbaa !18
  %84 = load i8, ptr %82, align 1, !dbg !129, !tbaa !18
  %85 = icmp ne i8 %84, 0, !dbg !129
  %86 = add nuw i64 %39, 1, !dbg !132
  %87 = icmp ult i64 %86, %32, !dbg !132
  %88 = select i1 %85, i1 %87, i1 false, !dbg !132
  br i1 %88, label %38, label %89, !dbg !133, !llvm.loop !166

89:                                               ; preds = %81, %20
  %90 = phi i64 [ 0, %20 ], [ %39, %81 ]
  %91 = getelementptr inbounds i8, ptr %31, i64 %90, !dbg !168
  store i8 0, ptr %91, align 1, !dbg !169, !tbaa !18
  br label %92, !dbg !168

92:                                               ; preds = %77, %89
  %93 = phi i64 [ %80, %77 ], [ %90, %89 ], !dbg !170
  %94 = add i64 %93, %30, !dbg !171
  br label %108

95:                                               ; preds = %16, %10
  %96 = getelementptr inbounds i8, ptr %14, i64 1, !dbg !172
  %97 = getelementptr inbounds i8, ptr %0, i64 %13, !dbg !173
  store i8 %12, ptr %97, align 1, !dbg !174, !tbaa !18
  %98 = load i8, ptr %96, align 1, !dbg !108, !tbaa !18
  %99 = icmp ne i8 %98, 0, !dbg !108
  %100 = add nuw i64 %11, 1, !dbg !109
  %101 = icmp ult i64 %100, %1, !dbg !109
  %102 = select i1 %99, i1 %101, i1 false, !dbg !109
  br i1 %102, label %10, label %105, !dbg !110, !llvm.loop !175

103:                                              ; preds = %5
  %104 = icmp eq i64 %1, 0, !dbg !177
  br i1 %104, label %108, label %105, !dbg !177

105:                                              ; preds = %95, %103
  %106 = phi i64 [ 0, %103 ], [ %11, %95 ]
  %107 = getelementptr inbounds i8, ptr %0, i64 %106, !dbg !178
  store i8 0, ptr %107, align 1, !dbg !179, !tbaa !18
  br label %108, !dbg !178

108:                                              ; preds = %103, %105, %92
  %109 = phi i64 [ %94, %92 ], [ %106, %105 ], [ 0, %103 ], !dbg !180
  ret i64 %109, !dbg !181
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #2 = { nofree nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "t07_variadic_tuple_fmt.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "t07_tuple_sum", scope: !1, file: !1, line: 63, type: !9, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 66, column: 3, scope: !8)
!12 = distinct !DISubprogram(name: "t07_format", scope: !1, file: !1, line: 69, type: !9, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!13 = !DILocation(line: 50, column: 15, scope: !14, inlinedAt: !15)
!14 = distinct !DISubprogram(name: "format_to<int, double, const char *, char, long>", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!15 = distinct !DILocation(line: 70, column: 10, scope: !12)
!16 = !DILocation(line: 50, column: 3, scope: !14, inlinedAt: !15)
!17 = !DILocation(line: 57, column: 14, scope: !14, inlinedAt: !15)
!18 = !{!19, !19, i64 0}
!19 = !{!"omnipotent char", !20, i64 0}
!20 = !{!"Simple C++ TBAA"}
!21 = distinct !{!21, !16, !22, !23}
!22 = !DILocation(line: 58, column: 3, scope: !14, inlinedAt: !15)
!23 = !{!"llvm.loop.mustprogress"}
!24 = !DILocation(line: 57, column: 5, scope: !14, inlinedAt: !15)
!25 = !DILocation(line: 52, column: 23, scope: !14, inlinedAt: !15)
!26 = !DILocation(line: 52, column: 30, scope: !14, inlinedAt: !15)
!27 = !DILocation(line: 34, column: 58, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "put", scope: !1, file: !1, line: 34, type: !9, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!29 = distinct !DILocation(line: 52, column: 15, scope: !14, inlinedAt: !15)
!30 = !DILocation(line: 53, column: 12, scope: !14, inlinedAt: !15)
!31 = !DILocation(line: 53, column: 9, scope: !14, inlinedAt: !15)
!32 = !DILocation(line: 54, column: 13, scope: !14, inlinedAt: !15)
!33 = !DILocation(line: 54, column: 11, scope: !14, inlinedAt: !15)
!34 = !DILocation(line: 55, column: 32, scope: !14, inlinedAt: !15)
!35 = !DILocation(line: 55, column: 39, scope: !14, inlinedAt: !15)
!36 = !DILocation(line: 55, column: 18, scope: !14, inlinedAt: !15)
!37 = !DILocation(line: 55, column: 16, scope: !14, inlinedAt: !15)
!38 = !DILocation(line: 59, column: 7, scope: !14, inlinedAt: !15)
!39 = !DILocation(line: 59, column: 10, scope: !14, inlinedAt: !15)
!40 = !DILocation(line: 59, column: 17, scope: !14, inlinedAt: !15)
!41 = !DILocation(line: 0, scope: !14, inlinedAt: !15)
!42 = !DILocation(line: 70, column: 3, scope: !12)
!43 = distinct !DISubprogram(name: "format_to<double, const char *, char, long>", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!44 = !DILocation(line: 50, column: 10, scope: !43)
!45 = !DILocation(line: 50, column: 15, scope: !43)
!46 = !DILocation(line: 50, column: 3, scope: !43)
!47 = !DILocation(line: 51, column: 16, scope: !43)
!48 = !DILocation(line: 51, column: 23, scope: !43)
!49 = !DILocation(line: 51, column: 26, scope: !43)
!50 = !DILocation(line: 51, column: 33, scope: !43)
!51 = !DILocation(line: 51, column: 9, scope: !43)
!52 = !DILocation(line: 52, column: 23, scope: !43)
!53 = !DILocation(line: 52, column: 30, scope: !43)
!54 = !DILocation(line: 36, column: 61, scope: !55, inlinedAt: !56)
!55 = distinct !DISubprogram(name: "put", scope: !1, file: !1, line: 36, type: !9, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!56 = distinct !DILocation(line: 52, column: 15, scope: !43)
!57 = !DILocation(line: 53, column: 12, scope: !43)
!58 = !DILocation(line: 53, column: 9, scope: !43)
!59 = !DILocation(line: 54, column: 13, scope: !43)
!60 = !DILocation(line: 54, column: 11, scope: !43)
!61 = !DILocation(line: 55, column: 32, scope: !43)
!62 = !DILocation(line: 55, column: 39, scope: !43)
!63 = !DILocation(line: 55, column: 48, scope: !43)
!64 = !DILocation(line: 50, column: 10, scope: !65, inlinedAt: !66)
!65 = distinct !DISubprogram(name: "format_to<const char *, char, long>", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!66 = distinct !DILocation(line: 55, column: 18, scope: !43)
!67 = !DILocation(line: 50, column: 15, scope: !65, inlinedAt: !66)
!68 = !DILocation(line: 50, column: 3, scope: !65, inlinedAt: !66)
!69 = !DILocation(line: 51, column: 16, scope: !65, inlinedAt: !66)
!70 = !DILocation(line: 51, column: 23, scope: !65, inlinedAt: !66)
!71 = !DILocation(line: 51, column: 26, scope: !65, inlinedAt: !66)
!72 = !DILocation(line: 51, column: 33, scope: !65, inlinedAt: !66)
!73 = !DILocation(line: 51, column: 9, scope: !65, inlinedAt: !66)
!74 = !DILocation(line: 52, column: 23, scope: !65, inlinedAt: !66)
!75 = !DILocation(line: 52, column: 30, scope: !65, inlinedAt: !66)
!76 = !DILocation(line: 37, column: 66, scope: !77, inlinedAt: !78)
!77 = distinct !DISubprogram(name: "put", scope: !1, file: !1, line: 37, type: !9, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!78 = distinct !DILocation(line: 52, column: 15, scope: !65, inlinedAt: !66)
!79 = !DILocation(line: 53, column: 12, scope: !65, inlinedAt: !66)
!80 = !DILocation(line: 53, column: 9, scope: !65, inlinedAt: !66)
!81 = !DILocation(line: 54, column: 13, scope: !65, inlinedAt: !66)
!82 = !DILocation(line: 54, column: 11, scope: !65, inlinedAt: !66)
!83 = !DILocation(line: 55, column: 32, scope: !65, inlinedAt: !66)
!84 = !DILocation(line: 55, column: 39, scope: !65, inlinedAt: !66)
!85 = !DILocation(line: 55, column: 48, scope: !65, inlinedAt: !66)
!86 = !DILocation(line: 55, column: 18, scope: !65, inlinedAt: !66)
!87 = !DILocation(line: 55, column: 16, scope: !65, inlinedAt: !66)
!88 = !DILocation(line: 57, column: 20, scope: !65, inlinedAt: !66)
!89 = !DILocation(line: 57, column: 5, scope: !65, inlinedAt: !66)
!90 = !DILocation(line: 57, column: 14, scope: !65, inlinedAt: !66)
!91 = distinct !{!91, !68, !92, !23}
!92 = !DILocation(line: 58, column: 3, scope: !65, inlinedAt: !66)
!93 = !DILocation(line: 59, column: 10, scope: !65, inlinedAt: !66)
!94 = !DILocation(line: 59, column: 17, scope: !65, inlinedAt: !66)
!95 = !DILocation(line: 0, scope: !65, inlinedAt: !66)
!96 = !DILocation(line: 55, column: 16, scope: !43)
!97 = !DILocation(line: 57, column: 20, scope: !43)
!98 = !DILocation(line: 57, column: 5, scope: !43)
!99 = !DILocation(line: 57, column: 14, scope: !43)
!100 = distinct !{!100, !46, !101, !23}
!101 = !DILocation(line: 58, column: 3, scope: !43)
!102 = !DILocation(line: 59, column: 7, scope: !43)
!103 = !DILocation(line: 59, column: 10, scope: !43)
!104 = !DILocation(line: 59, column: 17, scope: !43)
!105 = !DILocation(line: 0, scope: !43)
!106 = !DILocation(line: 61, column: 1, scope: !43)
!107 = distinct !DISubprogram(name: "format_to<char, long>", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!108 = !DILocation(line: 50, column: 10, scope: !107)
!109 = !DILocation(line: 50, column: 15, scope: !107)
!110 = !DILocation(line: 50, column: 3, scope: !107)
!111 = !DILocation(line: 51, column: 16, scope: !107)
!112 = !DILocation(line: 51, column: 23, scope: !107)
!113 = !DILocation(line: 51, column: 26, scope: !107)
!114 = !DILocation(line: 51, column: 33, scope: !107)
!115 = !DILocation(line: 51, column: 9, scope: !107)
!116 = !DILocation(line: 52, column: 23, scope: !107)
!117 = !DILocation(line: 52, column: 30, scope: !107)
!118 = !DILocation(line: 38, column: 87, scope: !119, inlinedAt: !120)
!119 = distinct !DISubprogram(name: "put", scope: !1, file: !1, line: 38, type: !9, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!120 = distinct !DILocation(line: 52, column: 15, scope: !107)
!121 = !DILocation(line: 38, column: 59, scope: !119, inlinedAt: !120)
!122 = !DILocation(line: 53, column: 12, scope: !107)
!123 = !DILocation(line: 53, column: 9, scope: !107)
!124 = !DILocation(line: 54, column: 13, scope: !107)
!125 = !DILocation(line: 54, column: 11, scope: !107)
!126 = !DILocation(line: 55, column: 32, scope: !107)
!127 = !DILocation(line: 55, column: 39, scope: !107)
!128 = !DILocation(line: 55, column: 48, scope: !107)
!129 = !DILocation(line: 50, column: 10, scope: !130, inlinedAt: !131)
!130 = distinct !DISubprogram(name: "format_to<long>", scope: !1, file: !1, line: 48, type: !9, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!131 = distinct !DILocation(line: 55, column: 18, scope: !107)
!132 = !DILocation(line: 50, column: 15, scope: !130, inlinedAt: !131)
!133 = !DILocation(line: 50, column: 3, scope: !130, inlinedAt: !131)
!134 = !DILocation(line: 51, column: 16, scope: !130, inlinedAt: !131)
!135 = !DILocation(line: 51, column: 23, scope: !130, inlinedAt: !131)
!136 = !DILocation(line: 51, column: 26, scope: !130, inlinedAt: !131)
!137 = !DILocation(line: 51, column: 33, scope: !130, inlinedAt: !131)
!138 = !DILocation(line: 51, column: 9, scope: !130, inlinedAt: !131)
!139 = !DILocation(line: 52, column: 23, scope: !130, inlinedAt: !131)
!140 = !DILocation(line: 52, column: 30, scope: !130, inlinedAt: !131)
!141 = !DILocation(line: 35, column: 59, scope: !142, inlinedAt: !143)
!142 = distinct !DISubprogram(name: "put", scope: !1, file: !1, line: 35, type: !9, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!143 = distinct !DILocation(line: 52, column: 15, scope: !130, inlinedAt: !131)
!144 = !DILocation(line: 53, column: 12, scope: !130, inlinedAt: !131)
!145 = !DILocation(line: 53, column: 9, scope: !130, inlinedAt: !131)
!146 = !DILocation(line: 54, column: 13, scope: !130, inlinedAt: !131)
!147 = !DILocation(line: 54, column: 11, scope: !130, inlinedAt: !131)
!148 = !DILocation(line: 55, column: 32, scope: !130, inlinedAt: !131)
!149 = !DILocation(line: 55, column: 39, scope: !130, inlinedAt: !131)
!150 = !DILocation(line: 55, column: 48, scope: !130, inlinedAt: !131)
!151 = !DILocation(line: 42, column: 10, scope: !152, inlinedAt: !153)
!152 = distinct !DISubprogram(name: "format_to", scope: !1, file: !1, line: 40, type: !9, scopeLine: 40, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!153 = distinct !DILocation(line: 55, column: 18, scope: !130, inlinedAt: !131)
!154 = !DILocation(line: 42, column: 15, scope: !152, inlinedAt: !153)
!155 = !DILocation(line: 42, column: 3, scope: !152, inlinedAt: !153)
!156 = !DILocation(line: 42, column: 44, scope: !152, inlinedAt: !153)
!157 = !DILocation(line: 42, column: 29, scope: !152, inlinedAt: !153)
!158 = !DILocation(line: 42, column: 38, scope: !152, inlinedAt: !153)
!159 = distinct !{!159, !155, !156, !23}
!160 = !DILocation(line: 43, column: 10, scope: !152, inlinedAt: !153)
!161 = !DILocation(line: 43, column: 17, scope: !152, inlinedAt: !153)
!162 = !DILocation(line: 55, column: 16, scope: !130, inlinedAt: !131)
!163 = !DILocation(line: 57, column: 20, scope: !130, inlinedAt: !131)
!164 = !DILocation(line: 57, column: 5, scope: !130, inlinedAt: !131)
!165 = !DILocation(line: 57, column: 14, scope: !130, inlinedAt: !131)
!166 = distinct !{!166, !133, !167, !23}
!167 = !DILocation(line: 58, column: 3, scope: !130, inlinedAt: !131)
!168 = !DILocation(line: 59, column: 10, scope: !130, inlinedAt: !131)
!169 = !DILocation(line: 59, column: 17, scope: !130, inlinedAt: !131)
!170 = !DILocation(line: 0, scope: !130, inlinedAt: !131)
!171 = !DILocation(line: 55, column: 16, scope: !107)
!172 = !DILocation(line: 57, column: 20, scope: !107)
!173 = !DILocation(line: 57, column: 5, scope: !107)
!174 = !DILocation(line: 57, column: 14, scope: !107)
!175 = distinct !{!175, !110, !176, !23}
!176 = !DILocation(line: 58, column: 3, scope: !107)
!177 = !DILocation(line: 59, column: 7, scope: !107)
!178 = !DILocation(line: 59, column: 10, scope: !107)
!179 = !DILocation(line: 59, column: 17, scope: !107)
!180 = !DILocation(line: 0, scope: !107)
!181 = !DILocation(line: 61, column: 1, scope: !107)
