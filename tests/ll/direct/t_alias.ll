@g = global i32 0
@arr = global [4 x i32] zeroinitializer
@a = alias i32, ptr @g, partition "p2"
@b = alias i8, getelementptr (i8, ptr @g, i64 1)
@c = internal alias [4 x i32], ptr @arr
@fa = alias void (i32, ptr), ptr @f
@i = ifunc void (), ptr @res, partition "p3"
define void @f(i32 %x, ptr %p) {
  ret void
}
define ptr @res() {
  ret ptr @f
}
