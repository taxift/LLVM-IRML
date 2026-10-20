@g = internal addrspace(1) global [4 x i32] [i32 0, i32 1, i32 2, i32 3]
@h = addrspace(3) global i32 0, align 4
@t = thread_local(initialexec) global i32 0, align 4
@u = dso_local local_unnamed_addr global i32 0, align 4
@c = private unnamed_addr constant [3 x i8] c"ab\00", align 1
