; Calling conventions written in forms the IR printer does not use (6.3)
declare cc 10 void @a()
declare cc11 void @b()
declare ccc void @c()
declare cc 0 void @d()
declare cc8 void @e()
define void @f() {
  call cc 10 void @a()
  call ccc void @c()
  ret void
}
