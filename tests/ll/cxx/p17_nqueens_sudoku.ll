; ModuleID = 'p17_nqueens_sudoku.cpp'
source_filename = "p17_nqueens_sudoku.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [18 x i8] c"queens(%d) = %ld\0A\00", align 1
@.str.2 = private unnamed_addr constant [37 x i8] c"sudoku solved=%d valid=%d nodes=%ld\0A\00", align 1
@.str.3 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i64 @_Z13nqueens_countiijjj(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !8 {
  %6 = icmp eq i32 %1, %0, !dbg !11
  br i1 %6, label %30, label %7, !dbg !12

7:                                                ; preds = %5
  %8 = shl nsw i32 -1, %0, !dbg !13
  %9 = or i32 %8, %2, !dbg !14
  %10 = or i32 %9, %3, !dbg !14
  %11 = or i32 %10, %4, !dbg !14
  %12 = icmp eq i32 %11, -1, !dbg !15
  br i1 %12, label %30, label %13, !dbg !16

13:                                               ; preds = %7
  %14 = xor i32 %11, -1, !dbg !14
  %15 = add nsw i32 %1, 1
  br label %16, !dbg !16

16:                                               ; preds = %13, %16
  %17 = phi i32 [ %14, %13 ], [ %21, %16 ]
  %18 = phi i64 [ 0, %13 ], [ %28, %16 ]
  %19 = sub i32 0, %17, !dbg !17
  %20 = and i32 %17, %19, !dbg !18
  %21 = xor i32 %20, %17, !dbg !19
  %22 = or i32 %20, %2, !dbg !20
  %23 = or i32 %20, %3, !dbg !21
  %24 = shl i32 %23, 1, !dbg !22
  %25 = or i32 %20, %4, !dbg !23
  %26 = lshr i32 %25, 1, !dbg !24
  %27 = tail call noundef i64 @_Z13nqueens_countiijjj(i32 noundef %0, i32 noundef %15, i32 noundef %22, i32 noundef %24, i32 noundef %26), !dbg !25
  %28 = add nsw i64 %27, %18, !dbg !26
  %29 = icmp eq i32 %21, 0, !dbg !15
  br i1 %29, label %30, label %16, !dbg !16, !llvm.loop !27

30:                                               ; preds = %16, %7, %5
  %31 = phi i64 [ 1, %5 ], [ 0, %7 ], [ %28, %16 ], !dbg !30
  ret i64 %31, !dbg !31
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local noundef zeroext i1 @_Z9sudoku_okPKiii(ptr nocapture noundef readonly %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !32 {
  %4 = srem i32 %1, 9, !dbg !33
  %5 = sub nsw i32 %1, %4
  %6 = sext i32 %5 to i64, !dbg !34
  %7 = sext i32 %4 to i64, !dbg !34
  %8 = getelementptr inbounds i32, ptr %0, i64 %6, !dbg !35
  %9 = load i32, ptr %8, align 4, !dbg !35, !tbaa !36
  %10 = icmp eq i32 %9, %2, !dbg !40
  br i1 %10, label %154, label %105, !dbg !41

11:                                               ; preds = %105
  %12 = getelementptr i32, ptr %0, i64 %6, !dbg !35
  %13 = getelementptr i32, ptr %12, i64 1, !dbg !35
  %14 = load i32, ptr %13, align 4, !dbg !35, !tbaa !36
  %15 = icmp eq i32 %14, %2, !dbg !40
  br i1 %15, label %154, label %16, !dbg !41

16:                                               ; preds = %11
  %17 = getelementptr i32, ptr %0, i64 %7, !dbg !42
  %18 = getelementptr i32, ptr %17, i64 9, !dbg !42
  %19 = load i32, ptr %18, align 4, !dbg !42, !tbaa !36
  %20 = icmp eq i32 %19, %2, !dbg !43
  br i1 %20, label %154, label %21, !dbg !35

21:                                               ; preds = %16
  %22 = getelementptr i32, ptr %0, i64 %6, !dbg !35
  %23 = getelementptr i32, ptr %22, i64 2, !dbg !35
  %24 = load i32, ptr %23, align 4, !dbg !35, !tbaa !36
  %25 = icmp eq i32 %24, %2, !dbg !40
  br i1 %25, label %154, label %26, !dbg !41

26:                                               ; preds = %21
  %27 = getelementptr i32, ptr %0, i64 %7, !dbg !42
  %28 = getelementptr i32, ptr %27, i64 18, !dbg !42
  %29 = load i32, ptr %28, align 4, !dbg !42, !tbaa !36
  %30 = icmp eq i32 %29, %2, !dbg !43
  br i1 %30, label %154, label %31, !dbg !35

31:                                               ; preds = %26
  %32 = getelementptr i32, ptr %0, i64 %6, !dbg !35
  %33 = getelementptr i32, ptr %32, i64 3, !dbg !35
  %34 = load i32, ptr %33, align 4, !dbg !35, !tbaa !36
  %35 = icmp eq i32 %34, %2, !dbg !40
  br i1 %35, label %154, label %36, !dbg !41

36:                                               ; preds = %31
  %37 = getelementptr i32, ptr %0, i64 %7, !dbg !42
  %38 = getelementptr i32, ptr %37, i64 27, !dbg !42
  %39 = load i32, ptr %38, align 4, !dbg !42, !tbaa !36
  %40 = icmp eq i32 %39, %2, !dbg !43
  br i1 %40, label %154, label %41, !dbg !35

41:                                               ; preds = %36
  %42 = getelementptr i32, ptr %0, i64 %6, !dbg !35
  %43 = getelementptr i32, ptr %42, i64 4, !dbg !35
  %44 = load i32, ptr %43, align 4, !dbg !35, !tbaa !36
  %45 = icmp eq i32 %44, %2, !dbg !40
  br i1 %45, label %154, label %46, !dbg !41

46:                                               ; preds = %41
  %47 = getelementptr i32, ptr %0, i64 %7, !dbg !42
  %48 = getelementptr i32, ptr %47, i64 36, !dbg !42
  %49 = load i32, ptr %48, align 4, !dbg !42, !tbaa !36
  %50 = icmp eq i32 %49, %2, !dbg !43
  br i1 %50, label %154, label %51, !dbg !35

51:                                               ; preds = %46
  %52 = getelementptr i32, ptr %0, i64 %6, !dbg !35
  %53 = getelementptr i32, ptr %52, i64 5, !dbg !35
  %54 = load i32, ptr %53, align 4, !dbg !35, !tbaa !36
  %55 = icmp eq i32 %54, %2, !dbg !40
  br i1 %55, label %154, label %56, !dbg !41

56:                                               ; preds = %51
  %57 = getelementptr i32, ptr %0, i64 %7, !dbg !42
  %58 = getelementptr i32, ptr %57, i64 45, !dbg !42
  %59 = load i32, ptr %58, align 4, !dbg !42, !tbaa !36
  %60 = icmp eq i32 %59, %2, !dbg !43
  br i1 %60, label %154, label %61, !dbg !35

61:                                               ; preds = %56
  %62 = getelementptr i32, ptr %0, i64 %6, !dbg !35
  %63 = getelementptr i32, ptr %62, i64 6, !dbg !35
  %64 = load i32, ptr %63, align 4, !dbg !35, !tbaa !36
  %65 = icmp eq i32 %64, %2, !dbg !40
  br i1 %65, label %154, label %66, !dbg !41

66:                                               ; preds = %61
  %67 = getelementptr i32, ptr %0, i64 %7, !dbg !42
  %68 = getelementptr i32, ptr %67, i64 54, !dbg !42
  %69 = load i32, ptr %68, align 4, !dbg !42, !tbaa !36
  %70 = icmp eq i32 %69, %2, !dbg !43
  br i1 %70, label %154, label %71, !dbg !35

71:                                               ; preds = %66
  %72 = getelementptr i32, ptr %0, i64 %6, !dbg !35
  %73 = getelementptr i32, ptr %72, i64 7, !dbg !35
  %74 = load i32, ptr %73, align 4, !dbg !35, !tbaa !36
  %75 = icmp eq i32 %74, %2, !dbg !40
  br i1 %75, label %154, label %76, !dbg !41

76:                                               ; preds = %71
  %77 = getelementptr i32, ptr %0, i64 %7, !dbg !42
  %78 = getelementptr i32, ptr %77, i64 63, !dbg !42
  %79 = load i32, ptr %78, align 4, !dbg !42, !tbaa !36
  %80 = icmp eq i32 %79, %2, !dbg !43
  br i1 %80, label %154, label %81, !dbg !35

81:                                               ; preds = %76
  %82 = getelementptr i32, ptr %0, i64 %6, !dbg !35
  %83 = getelementptr i32, ptr %82, i64 8, !dbg !35
  %84 = load i32, ptr %83, align 4, !dbg !35, !tbaa !36
  %85 = icmp eq i32 %84, %2, !dbg !40
  br i1 %85, label %154, label %86, !dbg !41

86:                                               ; preds = %81
  %87 = getelementptr i32, ptr %0, i64 %7, !dbg !42
  %88 = getelementptr i32, ptr %87, i64 72, !dbg !42
  %89 = load i32, ptr %88, align 4, !dbg !42, !tbaa !36
  %90 = icmp eq i32 %89, %2, !dbg !43
  br i1 %90, label %154, label %91, !dbg !35

91:                                               ; preds = %86
  %92 = sdiv i32 %1, 27, !dbg !44
  %93 = mul nsw i32 %92, 3, !dbg !45
  %94 = trunc i32 %4 to i8, !dbg !46
  %95 = srem i8 %94, 3, !dbg !46
  %96 = sext i8 %95 to i32, !dbg !46
  %97 = sub nsw i32 %4, %96, !dbg !46
  %98 = sext i32 %93 to i64, !dbg !47
  %99 = sext i32 %97 to i64, !dbg !47
  %100 = mul nsw i64 %98, 9
  %101 = add nsw i64 %100, %99
  %102 = getelementptr inbounds i32, ptr %0, i64 %101, !dbg !48
  %103 = load i32, ptr %102, align 4, !dbg !48, !tbaa !36
  %104 = icmp eq i32 %103, %2, !dbg !49
  br i1 %104, label %153, label %109, !dbg !48

105:                                              ; preds = %3
  %106 = getelementptr inbounds i32, ptr %0, i64 %7, !dbg !42
  %107 = load i32, ptr %106, align 4, !dbg !42, !tbaa !36
  %108 = icmp eq i32 %107, %2, !dbg !43
  br i1 %108, label %154, label %11, !dbg !35

109:                                              ; preds = %91
  %110 = getelementptr i32, ptr %0, i64 %101, !dbg !48
  %111 = getelementptr i32, ptr %110, i64 1, !dbg !48
  %112 = load i32, ptr %111, align 4, !dbg !48, !tbaa !36
  %113 = icmp eq i32 %112, %2, !dbg !49
  br i1 %113, label %153, label %114, !dbg !48

114:                                              ; preds = %109
  %115 = getelementptr i32, ptr %0, i64 %101, !dbg !48
  %116 = getelementptr i32, ptr %115, i64 2, !dbg !48
  %117 = load i32, ptr %116, align 4, !dbg !48, !tbaa !36
  %118 = icmp eq i32 %117, %2, !dbg !49
  br i1 %118, label %153, label %119, !dbg !48

119:                                              ; preds = %114
  %120 = mul nsw i64 %98, 9
  %121 = add nsw i64 %120, 9
  %122 = add nsw i64 %121, %99
  %123 = getelementptr inbounds i32, ptr %0, i64 %122, !dbg !48
  %124 = load i32, ptr %123, align 4, !dbg !48, !tbaa !36
  %125 = icmp eq i32 %124, %2, !dbg !49
  br i1 %125, label %153, label %126, !dbg !48

126:                                              ; preds = %119
  %127 = getelementptr i32, ptr %0, i64 %122, !dbg !48
  %128 = getelementptr i32, ptr %127, i64 1, !dbg !48
  %129 = load i32, ptr %128, align 4, !dbg !48, !tbaa !36
  %130 = icmp eq i32 %129, %2, !dbg !49
  br i1 %130, label %153, label %131, !dbg !48

131:                                              ; preds = %126
  %132 = getelementptr i32, ptr %0, i64 %122, !dbg !48
  %133 = getelementptr i32, ptr %132, i64 2, !dbg !48
  %134 = load i32, ptr %133, align 4, !dbg !48, !tbaa !36
  %135 = icmp eq i32 %134, %2, !dbg !49
  br i1 %135, label %153, label %136, !dbg !48

136:                                              ; preds = %131
  %137 = mul nsw i64 %98, 9
  %138 = add nsw i64 %137, 18
  %139 = add nsw i64 %138, %99
  %140 = getelementptr inbounds i32, ptr %0, i64 %139, !dbg !48
  %141 = load i32, ptr %140, align 4, !dbg !48, !tbaa !36
  %142 = icmp eq i32 %141, %2, !dbg !49
  br i1 %142, label %153, label %143, !dbg !48

143:                                              ; preds = %136
  %144 = getelementptr i32, ptr %0, i64 %139, !dbg !48
  %145 = getelementptr i32, ptr %144, i64 1, !dbg !48
  %146 = load i32, ptr %145, align 4, !dbg !48, !tbaa !36
  %147 = icmp eq i32 %146, %2, !dbg !49
  br i1 %147, label %153, label %148, !dbg !48

148:                                              ; preds = %143
  %149 = getelementptr i32, ptr %0, i64 %139, !dbg !48
  %150 = getelementptr i32, ptr %149, i64 2, !dbg !48
  %151 = load i32, ptr %150, align 4, !dbg !48, !tbaa !36
  %152 = icmp eq i32 %151, %2, !dbg !49
  br i1 %152, label %153, label %154, !dbg !48

153:                                              ; preds = %148, %143, %136, %131, %126, %119, %114, %109, %91
  br label %154, !dbg !50

154:                                              ; preds = %105, %3, %11, %16, %21, %26, %31, %36, %41, %46, %51, %56, %61, %66, %71, %76, %81, %86, %148, %153
  %155 = phi i1 [ false, %153 ], [ true, %148 ], [ false, %86 ], [ false, %81 ], [ false, %76 ], [ false, %71 ], [ false, %66 ], [ false, %61 ], [ false, %56 ], [ false, %51 ], [ false, %46 ], [ false, %41 ], [ false, %36 ], [ false, %31 ], [ false, %26 ], [ false, %21 ], [ false, %16 ], [ false, %11 ], [ false, %3 ], [ false, %105 ], !dbg !51
  ret i1 %155, !dbg !50
}

; Function Attrs: mustprogress nofree nosync nounwind memory(argmem: readwrite) uwtable
define dso_local noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr nocapture noundef %0, ptr nocapture noundef nonnull align 8 dereferenceable(8) %1) local_unnamed_addr #3 !dbg !52 {
  br label %3, !dbg !53

3:                                                ; preds = %54, %2
  %4 = phi i64 [ 0, %2 ], [ %55, %54 ]
  %5 = getelementptr inbounds i32, ptr %0, i64 %4, !dbg !54
  %6 = load i32, ptr %5, align 4, !dbg !54, !tbaa !36
  %7 = icmp eq i32 %6, 0, !dbg !55
  br i1 %7, label %8, label %14, !dbg !54

8:                                                ; preds = %49, %44, %39, %34, %29, %24, %19, %14, %3
  %9 = phi i64 [ %4, %3 ], [ %15, %14 ], [ %20, %19 ], [ %25, %24 ], [ %30, %29 ], [ %35, %34 ], [ %40, %39 ], [ %45, %44 ], [ %50, %49 ]
  %10 = trunc i64 %9 to i32
  %11 = and i64 %9, 4294967295
  %12 = getelementptr inbounds i32, ptr %0, i64 %11
  %13 = tail call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %0, i32 noundef %10, i32 noundef 1), !dbg !56
  br i1 %13, label %57, label %62, !dbg !57

14:                                               ; preds = %3
  %15 = add nuw nsw i64 %4, 1, !dbg !58
  %16 = getelementptr inbounds i32, ptr %0, i64 %15, !dbg !54
  %17 = load i32, ptr %16, align 4, !dbg !54, !tbaa !36
  %18 = icmp eq i32 %17, 0, !dbg !55
  br i1 %18, label %8, label %19, !dbg !54

19:                                               ; preds = %14
  %20 = add nuw nsw i64 %4, 2, !dbg !58
  %21 = getelementptr inbounds i32, ptr %0, i64 %20, !dbg !54
  %22 = load i32, ptr %21, align 4, !dbg !54, !tbaa !36
  %23 = icmp eq i32 %22, 0, !dbg !55
  br i1 %23, label %8, label %24, !dbg !54

24:                                               ; preds = %19
  %25 = add nuw nsw i64 %4, 3, !dbg !58
  %26 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !54
  %27 = load i32, ptr %26, align 4, !dbg !54, !tbaa !36
  %28 = icmp eq i32 %27, 0, !dbg !55
  br i1 %28, label %8, label %29, !dbg !54

29:                                               ; preds = %24
  %30 = add nuw nsw i64 %4, 4, !dbg !58
  %31 = getelementptr inbounds i32, ptr %0, i64 %30, !dbg !54
  %32 = load i32, ptr %31, align 4, !dbg !54, !tbaa !36
  %33 = icmp eq i32 %32, 0, !dbg !55
  br i1 %33, label %8, label %34, !dbg !54

34:                                               ; preds = %29
  %35 = add nuw nsw i64 %4, 5, !dbg !58
  %36 = getelementptr inbounds i32, ptr %0, i64 %35, !dbg !54
  %37 = load i32, ptr %36, align 4, !dbg !54, !tbaa !36
  %38 = icmp eq i32 %37, 0, !dbg !55
  br i1 %38, label %8, label %39, !dbg !54

39:                                               ; preds = %34
  %40 = add nuw nsw i64 %4, 6, !dbg !58
  %41 = getelementptr inbounds i32, ptr %0, i64 %40, !dbg !54
  %42 = load i32, ptr %41, align 4, !dbg !54, !tbaa !36
  %43 = icmp eq i32 %42, 0, !dbg !55
  br i1 %43, label %8, label %44, !dbg !54

44:                                               ; preds = %39
  %45 = add nuw nsw i64 %4, 7, !dbg !58
  %46 = getelementptr inbounds i32, ptr %0, i64 %45, !dbg !54
  %47 = load i32, ptr %46, align 4, !dbg !54, !tbaa !36
  %48 = icmp eq i32 %47, 0, !dbg !55
  br i1 %48, label %8, label %49, !dbg !54

49:                                               ; preds = %44
  %50 = add nuw nsw i64 %4, 8, !dbg !58
  %51 = getelementptr inbounds i32, ptr %0, i64 %50, !dbg !54
  %52 = load i32, ptr %51, align 4, !dbg !54, !tbaa !36
  %53 = icmp eq i32 %52, 0, !dbg !55
  br i1 %53, label %8, label %54, !dbg !54

54:                                               ; preds = %49
  %55 = add nuw nsw i64 %4, 9, !dbg !58
  %56 = icmp eq i64 %55, 81, !dbg !59
  br i1 %56, label %118, label %3, !dbg !53, !llvm.loop !60

57:                                               ; preds = %8
  %58 = load i64, ptr %1, align 8, !dbg !62, !tbaa !63
  %59 = add nsw i64 %58, 1, !dbg !62
  store i64 %59, ptr %1, align 8, !dbg !62, !tbaa !63
  store i32 1, ptr %12, align 4, !dbg !65, !tbaa !36
  %60 = tail call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %0, ptr noundef nonnull align 8 dereferenceable(8) %1), !dbg !66
  br i1 %60, label %118, label %61, !dbg !66

61:                                               ; preds = %57
  store i32 0, ptr %12, align 4, !dbg !67, !tbaa !36
  br label %62, !dbg !68

62:                                               ; preds = %8, %61
  %63 = tail call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %0, i32 noundef %10, i32 noundef 2), !dbg !56
  br i1 %63, label %64, label %69, !dbg !57

64:                                               ; preds = %62
  %65 = load i64, ptr %1, align 8, !dbg !62, !tbaa !63
  %66 = add nsw i64 %65, 1, !dbg !62
  store i64 %66, ptr %1, align 8, !dbg !62, !tbaa !63
  store i32 2, ptr %12, align 4, !dbg !65, !tbaa !36
  %67 = tail call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %0, ptr noundef nonnull align 8 dereferenceable(8) %1), !dbg !66
  br i1 %67, label %118, label %68, !dbg !66

68:                                               ; preds = %64
  store i32 0, ptr %12, align 4, !dbg !67, !tbaa !36
  br label %69, !dbg !68

69:                                               ; preds = %68, %62
  %70 = tail call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %0, i32 noundef %10, i32 noundef 3), !dbg !56
  br i1 %70, label %71, label %76, !dbg !57

71:                                               ; preds = %69
  %72 = load i64, ptr %1, align 8, !dbg !62, !tbaa !63
  %73 = add nsw i64 %72, 1, !dbg !62
  store i64 %73, ptr %1, align 8, !dbg !62, !tbaa !63
  store i32 3, ptr %12, align 4, !dbg !65, !tbaa !36
  %74 = tail call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %0, ptr noundef nonnull align 8 dereferenceable(8) %1), !dbg !66
  br i1 %74, label %118, label %75, !dbg !66

75:                                               ; preds = %71
  store i32 0, ptr %12, align 4, !dbg !67, !tbaa !36
  br label %76, !dbg !68

76:                                               ; preds = %75, %69
  %77 = tail call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %0, i32 noundef %10, i32 noundef 4), !dbg !56
  br i1 %77, label %78, label %83, !dbg !57

78:                                               ; preds = %76
  %79 = load i64, ptr %1, align 8, !dbg !62, !tbaa !63
  %80 = add nsw i64 %79, 1, !dbg !62
  store i64 %80, ptr %1, align 8, !dbg !62, !tbaa !63
  store i32 4, ptr %12, align 4, !dbg !65, !tbaa !36
  %81 = tail call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %0, ptr noundef nonnull align 8 dereferenceable(8) %1), !dbg !66
  br i1 %81, label %118, label %82, !dbg !66

82:                                               ; preds = %78
  store i32 0, ptr %12, align 4, !dbg !67, !tbaa !36
  br label %83, !dbg !68

83:                                               ; preds = %82, %76
  %84 = tail call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %0, i32 noundef %10, i32 noundef 5), !dbg !56
  br i1 %84, label %85, label %90, !dbg !57

85:                                               ; preds = %83
  %86 = load i64, ptr %1, align 8, !dbg !62, !tbaa !63
  %87 = add nsw i64 %86, 1, !dbg !62
  store i64 %87, ptr %1, align 8, !dbg !62, !tbaa !63
  store i32 5, ptr %12, align 4, !dbg !65, !tbaa !36
  %88 = tail call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %0, ptr noundef nonnull align 8 dereferenceable(8) %1), !dbg !66
  br i1 %88, label %118, label %89, !dbg !66

89:                                               ; preds = %85
  store i32 0, ptr %12, align 4, !dbg !67, !tbaa !36
  br label %90, !dbg !68

90:                                               ; preds = %89, %83
  %91 = tail call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %0, i32 noundef %10, i32 noundef 6), !dbg !56
  br i1 %91, label %92, label %97, !dbg !57

92:                                               ; preds = %90
  %93 = load i64, ptr %1, align 8, !dbg !62, !tbaa !63
  %94 = add nsw i64 %93, 1, !dbg !62
  store i64 %94, ptr %1, align 8, !dbg !62, !tbaa !63
  store i32 6, ptr %12, align 4, !dbg !65, !tbaa !36
  %95 = tail call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %0, ptr noundef nonnull align 8 dereferenceable(8) %1), !dbg !66
  br i1 %95, label %118, label %96, !dbg !66

96:                                               ; preds = %92
  store i32 0, ptr %12, align 4, !dbg !67, !tbaa !36
  br label %97, !dbg !68

97:                                               ; preds = %96, %90
  %98 = tail call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %0, i32 noundef %10, i32 noundef 7), !dbg !56
  br i1 %98, label %99, label %104, !dbg !57

99:                                               ; preds = %97
  %100 = load i64, ptr %1, align 8, !dbg !62, !tbaa !63
  %101 = add nsw i64 %100, 1, !dbg !62
  store i64 %101, ptr %1, align 8, !dbg !62, !tbaa !63
  store i32 7, ptr %12, align 4, !dbg !65, !tbaa !36
  %102 = tail call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %0, ptr noundef nonnull align 8 dereferenceable(8) %1), !dbg !66
  br i1 %102, label %118, label %103, !dbg !66

103:                                              ; preds = %99
  store i32 0, ptr %12, align 4, !dbg !67, !tbaa !36
  br label %104, !dbg !68

104:                                              ; preds = %103, %97
  %105 = tail call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %0, i32 noundef %10, i32 noundef 8), !dbg !56
  br i1 %105, label %106, label %111, !dbg !57

106:                                              ; preds = %104
  %107 = load i64, ptr %1, align 8, !dbg !62, !tbaa !63
  %108 = add nsw i64 %107, 1, !dbg !62
  store i64 %108, ptr %1, align 8, !dbg !62, !tbaa !63
  store i32 8, ptr %12, align 4, !dbg !65, !tbaa !36
  %109 = tail call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %0, ptr noundef nonnull align 8 dereferenceable(8) %1), !dbg !66
  br i1 %109, label %118, label %110, !dbg !66

110:                                              ; preds = %106
  store i32 0, ptr %12, align 4, !dbg !67, !tbaa !36
  br label %111, !dbg !68

111:                                              ; preds = %110, %104
  %112 = tail call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %0, i32 noundef %10, i32 noundef 9), !dbg !56
  br i1 %112, label %113, label %118, !dbg !57

113:                                              ; preds = %111
  %114 = load i64, ptr %1, align 8, !dbg !62, !tbaa !63
  %115 = add nsw i64 %114, 1, !dbg !62
  store i64 %115, ptr %1, align 8, !dbg !62, !tbaa !63
  store i32 9, ptr %12, align 4, !dbg !65, !tbaa !36
  %116 = tail call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %0, ptr noundef nonnull align 8 dereferenceable(8) %1), !dbg !66
  br i1 %116, label %118, label %117, !dbg !66

117:                                              ; preds = %113
  store i32 0, ptr %12, align 4, !dbg !67, !tbaa !36
  br label %118, !dbg !68

118:                                              ; preds = %54, %57, %64, %71, %78, %85, %92, %99, %106, %113, %117, %111
  %119 = phi i1 [ true, %57 ], [ true, %64 ], [ true, %71 ], [ true, %78 ], [ true, %85 ], [ true, %92 ], [ true, %99 ], [ true, %106 ], [ true, %113 ], [ false, %117 ], [ false, %111 ], [ true, %54 ], !dbg !69
  ret i1 %119, !dbg !70
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local noundef zeroext i1 @_Z12sudoku_validPKi(ptr nocapture noundef readonly %0) local_unnamed_addr #4 !dbg !71 {
  %2 = alloca [81 x i32], align 16
  %3 = load i32, ptr %0, align 4, !dbg !72, !tbaa !36
  call void @llvm.lifetime.start.p0(i64 324, ptr nonnull %2) #9, !dbg !73
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(324) %2, ptr noundef nonnull align 4 dereferenceable(324) %0, i64 324, i1 false), !dbg !74, !tbaa !36
  store i32 0, ptr %2, align 16, !dbg !75, !tbaa !36
  %4 = add i32 %3, -10, !dbg !76
  %5 = icmp ult i32 %4, -9, !dbg !76
  br i1 %5, label %22, label %12, !dbg !76

6:                                                ; preds = %18
  %7 = getelementptr inbounds i32, ptr %0, i64 %19, !dbg !72
  %8 = load i32, ptr %7, align 4, !dbg !72, !tbaa !36
  call void @llvm.lifetime.start.p0(i64 324, ptr nonnull %2) #9, !dbg !73
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(324) %2, ptr noundef nonnull align 4 dereferenceable(324) %0, i64 324, i1 false), !dbg !74, !tbaa !36
  %9 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %19, !dbg !77
  store i32 0, ptr %9, align 4, !dbg !75, !tbaa !36
  %10 = add i32 %8, -10, !dbg !76
  %11 = icmp ult i32 %10, -9, !dbg !76
  br i1 %11, label %22, label %12, !dbg !76, !llvm.loop !78

12:                                               ; preds = %1, %6
  %13 = phi i32 [ %8, %6 ], [ %3, %1 ]
  %14 = phi i1 [ %20, %6 ], [ false, %1 ]
  %15 = phi i64 [ %19, %6 ], [ 0, %1 ]
  %16 = trunc i64 %15 to i32, !dbg !81
  %17 = call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %2, i32 noundef %16, i32 noundef %13), !dbg !81
  br i1 %17, label %18, label %22, !dbg !82

18:                                               ; preds = %12
  call void @llvm.lifetime.end.p0(i64 324, ptr nonnull %2) #9, !dbg !80
  %19 = add nuw nsw i64 %15, 1, !dbg !83
  %20 = icmp ugt i64 %15, 79, !dbg !84
  %21 = icmp eq i64 %19, 81, !dbg !84
  br i1 %21, label %24, label %6, !dbg !79, !llvm.loop !78

22:                                               ; preds = %12, %6, %1
  %23 = phi i1 [ false, %1 ], [ %14, %12 ], [ %20, %6 ]
  call void @llvm.lifetime.end.p0(i64 324, ptr nonnull %2) #9, !dbg !80
  br label %24

24:                                               ; preds = %18, %22
  %25 = phi i1 [ %23, %22 ], [ %20, %18 ]
  ret i1 %25, !dbg !85
}

; Function Attrs: mustprogress nofree norecurse nounwind uwtable
define dso_local noundef i32 @main() local_unnamed_addr #5 !dbg !86 {
  %1 = alloca [81 x i32], align 16
  %2 = alloca [81 x i32], align 16
  %3 = alloca i64, align 8
  %4 = tail call noundef i64 @_Z13nqueens_countiijjj(i32 noundef 4, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0), !dbg !87
  %5 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef 4, i64 noundef %4), !dbg !88
  %6 = tail call noundef i64 @_Z13nqueens_countiijjj(i32 noundef 5, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0), !dbg !87
  %7 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef 5, i64 noundef %6), !dbg !88
  %8 = tail call noundef i64 @_Z13nqueens_countiijjj(i32 noundef 6, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0), !dbg !87
  %9 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef 6, i64 noundef %8), !dbg !88
  %10 = tail call noundef i64 @_Z13nqueens_countiijjj(i32 noundef 7, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0), !dbg !87
  %11 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef 7, i64 noundef %10), !dbg !88
  %12 = tail call noundef i64 @_Z13nqueens_countiijjj(i32 noundef 8, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0), !dbg !87
  %13 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef 8, i64 noundef %12), !dbg !88
  %14 = tail call noundef i64 @_Z13nqueens_countiijjj(i32 noundef 9, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0), !dbg !87
  %15 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef 9, i64 noundef %14), !dbg !88
  %16 = tail call noundef i64 @_Z13nqueens_countiijjj(i32 noundef 10, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0), !dbg !87
  %17 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i32 noundef 10, i64 noundef %16), !dbg !88
  call void @llvm.lifetime.start.p0(i64 324, ptr nonnull %2) #9, !dbg !89
  store <8 x i32> <i32 5, i32 3, i32 0, i32 0, i32 7, i32 0, i32 0, i32 0>, ptr %2, align 16, !dbg !90, !tbaa !36
  %18 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 8, !dbg !91
  store <8 x i32> <i32 0, i32 6, i32 0, i32 0, i32 1, i32 9, i32 5, i32 0>, ptr %18, align 16, !dbg !90, !tbaa !36
  %19 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 16, !dbg !91
  store <8 x i32> <i32 0, i32 0, i32 0, i32 9, i32 8, i32 0, i32 0, i32 0>, ptr %19, align 16, !dbg !90, !tbaa !36
  %20 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 24, !dbg !91
  store <8 x i32> <i32 0, i32 6, i32 0, i32 8, i32 0, i32 0, i32 0, i32 6>, ptr %20, align 16, !dbg !90, !tbaa !36
  %21 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 32, !dbg !91
  store <8 x i32> <i32 0, i32 0, i32 0, i32 3, i32 4, i32 0, i32 0, i32 8>, ptr %21, align 16, !dbg !90, !tbaa !36
  %22 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 40, !dbg !91
  store <8 x i32> <i32 0, i32 3, i32 0, i32 0, i32 1, i32 7, i32 0, i32 0>, ptr %22, align 16, !dbg !90, !tbaa !36
  %23 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 48, !dbg !91
  store <8 x i32> <i32 0, i32 2, i32 0, i32 0, i32 0, i32 6, i32 0, i32 6>, ptr %23, align 16, !dbg !90, !tbaa !36
  %24 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 56, !dbg !91
  store <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 2, i32 8, i32 0, i32 0>, ptr %24, align 16, !dbg !90, !tbaa !36
  %25 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 64, !dbg !91
  store <8 x i32> <i32 0, i32 0, i32 4, i32 1, i32 9, i32 0, i32 0, i32 5>, ptr %25, align 16, !dbg !90, !tbaa !36
  %26 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 72, !dbg !91
  store <8 x i32> <i32 0, i32 0, i32 0, i32 0, i32 8, i32 0, i32 0, i32 7>, ptr %26, align 16, !dbg !90, !tbaa !36
  %27 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 80, !dbg !91
  store i32 9, ptr %27, align 16, !dbg !90, !tbaa !36
  call void @llvm.lifetime.start.p0(i64 8, ptr nonnull %3) #9, !dbg !92
  store i64 0, ptr %3, align 8, !dbg !93, !tbaa !63
  %28 = call noundef zeroext i1 @_Z12sudoku_solvePiRl(ptr noundef nonnull %2, ptr noundef nonnull align 8 dereferenceable(8) %3), !dbg !94
  %29 = zext i1 %28 to i32, !dbg !95
  %30 = load i32, ptr %2, align 16, !dbg !96, !tbaa !36
  call void @llvm.lifetime.start.p0(i64 324, ptr nonnull %1) #9, !dbg !98
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(324) %1, ptr noundef nonnull align 16 dereferenceable(324) %2, i64 324, i1 false), !dbg !99, !tbaa !36
  store i32 0, ptr %1, align 16, !dbg !100, !tbaa !36
  %31 = add i32 %30, -10, !dbg !101
  %32 = icmp ult i32 %31, -9, !dbg !101
  br i1 %32, label %50, label %33, !dbg !101

33:                                               ; preds = %0
  %34 = call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %1, i32 noundef 0, i32 noundef %30), !dbg !102
  br i1 %34, label %44, label %50, !dbg !103

35:                                               ; preds = %44
  %36 = getelementptr inbounds i32, ptr %2, i64 %46, !dbg !96
  %37 = load i32, ptr %36, align 4, !dbg !96, !tbaa !36
  call void @llvm.lifetime.start.p0(i64 324, ptr nonnull %1) #9, !dbg !98
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(324) %1, ptr noundef nonnull align 16 dereferenceable(324) %2, i64 324, i1 false), !dbg !99, !tbaa !36
  %38 = getelementptr inbounds [81 x i32], ptr %1, i64 0, i64 %46, !dbg !104
  store i32 0, ptr %38, align 4, !dbg !100, !tbaa !36
  %39 = add i32 %37, -10, !dbg !101
  %40 = icmp ult i32 %39, -9, !dbg !101
  br i1 %40, label %48, label %41, !dbg !101, !llvm.loop !105

41:                                               ; preds = %35
  %42 = trunc i64 %46 to i32, !dbg !102
  %43 = call noundef zeroext i1 @_Z9sudoku_okPKiii(ptr noundef nonnull %1, i32 noundef %42, i32 noundef %37), !dbg !102
  br i1 %43, label %44, label %48, !dbg !103, !llvm.loop !105

44:                                               ; preds = %33, %41
  %45 = phi i64 [ %46, %41 ], [ 0, %33 ]
  call void @llvm.lifetime.end.p0(i64 324, ptr nonnull %1) #9, !dbg !107
  %46 = add nuw nsw i64 %45, 1, !dbg !108
  %47 = icmp eq i64 %46, 81, !dbg !109
  br i1 %47, label %52, label %35, !dbg !106, !llvm.loop !105

48:                                               ; preds = %35, %41
  %49 = icmp ugt i64 %45, 79
  br label %50, !dbg !107

50:                                               ; preds = %48, %33, %0
  %51 = phi i1 [ false, %0 ], [ false, %33 ], [ %49, %48 ]
  call void @llvm.lifetime.end.p0(i64 324, ptr nonnull %1) #9, !dbg !107
  br label %54

52:                                               ; preds = %44
  %53 = icmp ugt i64 %45, 79
  br label %54, !dbg !110

54:                                               ; preds = %52, %50
  %55 = phi i1 [ %51, %50 ], [ %53, %52 ]
  %56 = zext i1 %55 to i32, !dbg !110
  %57 = load i64, ptr %3, align 8, !dbg !111, !tbaa !63
  %58 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.2, i32 noundef %29, i32 noundef %56, i64 noundef %57), !dbg !112
  br label %59, !dbg !113

59:                                               ; preds = %54, %59
  %60 = phi i64 [ 0, %54 ], [ %98, %59 ]
  %61 = mul nuw nsw i64 %60, 9
  %62 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %61, !dbg !114
  %63 = load i32, ptr %62, align 4, !dbg !114, !tbaa !36
  %64 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %63), !dbg !115
  %65 = add nuw nsw i64 %61, 1, !dbg !116
  %66 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %65, !dbg !114
  %67 = load i32, ptr %66, align 4, !dbg !114, !tbaa !36
  %68 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %67), !dbg !115
  %69 = add nuw nsw i64 %61, 2, !dbg !116
  %70 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %69, !dbg !114
  %71 = load i32, ptr %70, align 4, !dbg !114, !tbaa !36
  %72 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %71), !dbg !115
  %73 = add nuw nsw i64 %61, 3, !dbg !116
  %74 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %73, !dbg !114
  %75 = load i32, ptr %74, align 4, !dbg !114, !tbaa !36
  %76 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %75), !dbg !115
  %77 = add nuw nsw i64 %61, 4, !dbg !116
  %78 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %77, !dbg !114
  %79 = load i32, ptr %78, align 4, !dbg !114, !tbaa !36
  %80 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %79), !dbg !115
  %81 = add nuw nsw i64 %61, 5, !dbg !116
  %82 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %81, !dbg !114
  %83 = load i32, ptr %82, align 4, !dbg !114, !tbaa !36
  %84 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %83), !dbg !115
  %85 = add nuw nsw i64 %61, 6, !dbg !116
  %86 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %85, !dbg !114
  %87 = load i32, ptr %86, align 4, !dbg !114, !tbaa !36
  %88 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %87), !dbg !115
  %89 = add nuw nsw i64 %61, 7, !dbg !116
  %90 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %89, !dbg !114
  %91 = load i32, ptr %90, align 4, !dbg !114, !tbaa !36
  %92 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %91), !dbg !115
  %93 = add nuw nsw i64 %61, 8, !dbg !116
  %94 = getelementptr inbounds [81 x i32], ptr %2, i64 0, i64 %93, !dbg !114
  %95 = load i32, ptr %94, align 4, !dbg !114, !tbaa !36
  %96 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str.3, i32 noundef %95), !dbg !115
  %97 = tail call i32 @putchar(i32 10), !dbg !117
  %98 = add nuw nsw i64 %60, 1, !dbg !118
  %99 = icmp eq i64 %98, 9, !dbg !119
  br i1 %99, label %100, label %59, !dbg !113, !llvm.loop !120

100:                                              ; preds = %59
  call void @llvm.lifetime.end.p0(i64 8, ptr nonnull %3) #9, !dbg !122
  call void @llvm.lifetime.end.p0(i64 324, ptr nonnull %2) #9, !dbg !122
  ret i32 0, !dbg !122
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #6

; Function Attrs: nofree nounwind
declare noundef i32 @putchar(i32 noundef) local_unnamed_addr #7

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #8

attributes #0 = { mustprogress nofree nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #3 = { mustprogress nofree nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #4 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #5 = { mustprogress nofree norecurse nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #6 = { nofree nounwind "no-trapping-math"="true" "prefer-vector-width"="256" "stack-protector-buffer-size"="8" "target-cpu"="skylake-avx512" "target-features"="+adx,+aes,+avx,+avx2,+avx512bw,+avx512cd,+avx512dq,+avx512f,+avx512vl,+bmi,+bmi2,+clflushopt,+clwb,+cmov,+crc32,+cx16,+cx8,+evex512,+f16c,+fma,+fsgsbase,+fxsr,+invpcid,+lzcnt,+mmx,+movbe,+pclmul,+pku,+popcnt,+prfchw,+rdrnd,+rdseed,+sahf,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+xsave,+xsavec,+xsaveopt,+xsaves" }
attributes #7 = { nofree nounwind }
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6}
!llvm.ident = !{!7}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Ubuntu clang version 18.1.3 (1ubuntu1)", isOptimized: true, runtimeVersion: 0, emissionKind: NoDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "p17_nqueens_sudoku.cpp", directory: ".")
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 8, !"PIC Level", i32 2}
!5 = !{i32 7, !"PIE Level", i32 2}
!6 = !{i32 7, !"uwtable", i32 2}
!7 = !{!"Ubuntu clang version 18.1.3 (1ubuntu1)"}
!8 = distinct !DISubprogram(name: "nqueens_count", scope: !1, file: !1, line: 5, type: !9, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!9 = !DISubroutineType(types: !10)
!10 = !{}
!11 = !DILocation(line: 6, column: 13, scope: !8)
!12 = !DILocation(line: 6, column: 9, scope: !8)
!13 = !DILocation(line: 8, column: 31, scope: !8)
!14 = !DILocation(line: 9, column: 27, scope: !8)
!15 = !DILocation(line: 10, column: 12, scope: !8)
!16 = !DILocation(line: 10, column: 5, scope: !8)
!17 = !DILocation(line: 11, column: 36, scope: !8)
!18 = !DILocation(line: 11, column: 30, scope: !8)
!19 = !DILocation(line: 12, column: 15, scope: !8)
!20 = !DILocation(line: 13, column: 49, scope: !8)
!21 = !DILocation(line: 13, column: 60, scope: !8)
!22 = !DILocation(line: 13, column: 67, scope: !8)
!23 = !DILocation(line: 13, column: 77, scope: !8)
!24 = !DILocation(line: 13, column: 84, scope: !8)
!25 = !DILocation(line: 13, column: 18, scope: !8)
!26 = !DILocation(line: 13, column: 15, scope: !8)
!27 = distinct !{!27, !16, !28, !29}
!28 = !DILocation(line: 14, column: 5, scope: !8)
!29 = !{!"llvm.loop.mustprogress"}
!30 = !DILocation(line: 0, scope: !8)
!31 = !DILocation(line: 16, column: 1, scope: !8)
!32 = distinct !DISubprogram(name: "sudoku_ok", scope: !1, file: !1, line: 18, type: !9, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!33 = !DILocation(line: 19, column: 30, scope: !32)
!34 = !DILocation(line: 20, column: 5, scope: !32)
!35 = !DILocation(line: 21, column: 13, scope: !32)
!36 = !{!37, !37, i64 0}
!37 = !{!"int", !38, i64 0}
!38 = !{!"omnipotent char", !39, i64 0}
!39 = !{!"Simple C++ TBAA"}
!40 = !DILocation(line: 21, column: 26, scope: !32)
!41 = !DILocation(line: 21, column: 31, scope: !32)
!42 = !DILocation(line: 21, column: 34, scope: !32)
!43 = !DILocation(line: 21, column: 47, scope: !32)
!44 = !DILocation(line: 23, column: 16, scope: !32)
!45 = !DILocation(line: 23, column: 20, scope: !32)
!46 = !DILocation(line: 23, column: 36, scope: !32)
!47 = !DILocation(line: 24, column: 5, scope: !32)
!48 = !DILocation(line: 26, column: 17, scope: !32)
!49 = !DILocation(line: 26, column: 42, scope: !32)
!50 = !DILocation(line: 28, column: 1, scope: !32)
!51 = !DILocation(line: 0, scope: !32)
!52 = distinct !DISubprogram(name: "sudoku_solve", scope: !1, file: !1, line: 30, type: !9, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!53 = !DILocation(line: 32, column: 5, scope: !52)
!54 = !DILocation(line: 33, column: 13, scope: !52)
!55 = !DILocation(line: 33, column: 18, scope: !52)
!56 = !DILocation(line: 36, column: 14, scope: !52)
!57 = !DILocation(line: 36, column: 13, scope: !52)
!58 = !DILocation(line: 32, column: 29, scope: !52)
!59 = !DILocation(line: 32, column: 23, scope: !52)
!60 = distinct !{!60, !53, !61, !29}
!61 = !DILocation(line: 33, column: 42, scope: !52)
!62 = !DILocation(line: 37, column: 9, scope: !52)
!63 = !{!64, !64, i64 0}
!64 = !{!"long", !38, i64 0}
!65 = !DILocation(line: 38, column: 16, scope: !52)
!66 = !DILocation(line: 39, column: 13, scope: !52)
!67 = !DILocation(line: 40, column: 16, scope: !52)
!68 = !DILocation(line: 41, column: 5, scope: !52)
!69 = !DILocation(line: 0, scope: !52)
!70 = !DILocation(line: 43, column: 1, scope: !52)
!71 = distinct !DISubprogram(name: "sudoku_valid", scope: !1, file: !1, line: 45, type: !9, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!72 = !DILocation(line: 47, column: 17, scope: !71)
!73 = !DILocation(line: 48, column: 9, scope: !71)
!74 = !DILocation(line: 49, column: 46, scope: !71)
!75 = !DILocation(line: 50, column: 17, scope: !71)
!76 = !DILocation(line: 51, column: 19, scope: !71)
!77 = !DILocation(line: 50, column: 9, scope: !71)
!78 = distinct !{!78, !79, !80, !29}
!79 = !DILocation(line: 46, column: 5, scope: !71)
!80 = !DILocation(line: 52, column: 5, scope: !71)
!81 = !DILocation(line: 51, column: 32, scope: !71)
!82 = !DILocation(line: 51, column: 13, scope: !71)
!83 = !DILocation(line: 46, column: 29, scope: !71)
!84 = !DILocation(line: 46, column: 23, scope: !71)
!85 = !DILocation(line: 54, column: 1, scope: !71)
!86 = distinct !DISubprogram(name: "main", scope: !1, file: !1, line: 56, type: !9, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0)
!87 = !DILocation(line: 57, column: 72, scope: !86)
!88 = !DILocation(line: 57, column: 35, scope: !86)
!89 = !DILocation(line: 60, column: 5, scope: !86)
!90 = !DILocation(line: 61, column: 39, scope: !86)
!91 = !DILocation(line: 61, column: 34, scope: !86)
!92 = !DILocation(line: 62, column: 5, scope: !86)
!93 = !DILocation(line: 62, column: 10, scope: !86)
!94 = !DILocation(line: 63, column: 19, scope: !86)
!95 = !DILocation(line: 64, column: 58, scope: !86)
!96 = !DILocation(line: 47, column: 17, scope: !71, inlinedAt: !97)
!97 = distinct !DILocation(line: 64, column: 66, scope: !86)
!98 = !DILocation(line: 48, column: 9, scope: !71, inlinedAt: !97)
!99 = !DILocation(line: 49, column: 46, scope: !71, inlinedAt: !97)
!100 = !DILocation(line: 50, column: 17, scope: !71, inlinedAt: !97)
!101 = !DILocation(line: 51, column: 19, scope: !71, inlinedAt: !97)
!102 = !DILocation(line: 51, column: 32, scope: !71, inlinedAt: !97)
!103 = !DILocation(line: 51, column: 13, scope: !71, inlinedAt: !97)
!104 = !DILocation(line: 50, column: 9, scope: !71, inlinedAt: !97)
!105 = distinct !{!105, !106, !107, !29}
!106 = !DILocation(line: 46, column: 5, scope: !71, inlinedAt: !97)
!107 = !DILocation(line: 52, column: 5, scope: !71, inlinedAt: !97)
!108 = !DILocation(line: 46, column: 29, scope: !71, inlinedAt: !97)
!109 = !DILocation(line: 46, column: 23, scope: !71, inlinedAt: !97)
!110 = !DILocation(line: 64, column: 66, scope: !86)
!111 = !DILocation(line: 64, column: 83, scope: !86)
!112 = !DILocation(line: 64, column: 5, scope: !86)
!113 = !DILocation(line: 65, column: 5, scope: !86)
!114 = !DILocation(line: 66, column: 55, scope: !86)
!115 = !DILocation(line: 66, column: 37, scope: !86)
!116 = !DILocation(line: 66, column: 63, scope: !86)
!117 = !DILocation(line: 67, column: 9, scope: !86)
!118 = !DILocation(line: 65, column: 28, scope: !86)
!119 = !DILocation(line: 65, column: 23, scope: !86)
!120 = distinct !{!120, !113, !121, !29}
!121 = !DILocation(line: 68, column: 5, scope: !86)
!122 = !DILocation(line: 70, column: 1, scope: !86)
