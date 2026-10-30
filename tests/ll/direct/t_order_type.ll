@g0 = global i32 0
%T = type { i32 }
@g = global %T { i32 1 }

define i32 @f() {
  %a = alloca %T
  %p = getelementptr %T, ptr %a, i32 0, i32 0
  %v = load i32, ptr %p
  ret i32 %v
}
