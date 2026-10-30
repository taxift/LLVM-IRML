@array = dso_local global [3 x [2 x i32]] [[2 x i32] [i32 1, i32 2], [2 x i32] [i32 3, i32 4], [2 x i32] [i32 5, i32 6]], align 16
@flat = global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16
@zero = global [8 x i32] zeroinitializer, align 16
@str = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1
@counter = dso_local local_unnamed_addr global i32 0, align 4
