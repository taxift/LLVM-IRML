; More statements split over lines or written together (section 18.6) and
; metadata nodes written in place (section 9.4).
@a = internal global [2 x i8] c"ab", align 1@b = internal global ptr @a
@used = appending global [1 x ptr] [ptr @a], section
"llvm.metadata"
@c = internal addrspace(1)
         global [2 x i32]
         [i32 1, i32 2], align 4

declare void @g()

define void @f(ptr %p) !prof !{!"function_entry_count", i64 7} {
  store i32 0, ptr %p, align 4 call void @g()
  store i32 1, ptr %p, !m !{!"x", !{}, !{!"y"}}
  %q = load i32, ptr addrspace(1) getelementptr inbounds
        ([2 x i32], ptr addrspace(1) @c, i64 0, i64 1), align 4
  call void @g() [
    "deopt"(i32 1,
            i32 2) ]
  ret void}

define void @h() { call void @g() ret void }

declare void @k()
    #0

@d = internal constant
  i32 sub (i32 ptrtoint (ptr @a to i32), i32 ptrtoint (ptr @b to i32)), !type !{i64 0, !"t"}

attributes #0 = { memory(argmem: read) nounwind }
