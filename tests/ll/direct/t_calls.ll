define void @f(ptr %p) {
  call void @g({ i32, i8 } { i32 1, i8 2 }, [2 x i32] [i32 3, i32 4])
  call void bitcast (ptr @g to ptr)(i32 5)
  %r = call i32 (ptr, ...) @printf(ptr %p, i32 6)
  call void asm sideeffect "nop", ""()
  tail call void @g(i32 7) #0
  ret void
}
declare void @g(...)
declare i32 @printf(ptr, ...)
attributes #0 = { nounwind }
