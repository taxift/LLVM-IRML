%struct.P = type { i32, double }
%class.bm1 = type { [64 x double] }
@g = global i32 0
@arr = global [2 x [3 x i32]] zeroinitializer
@v = global <4 x float> zeroinitializer
@p = global %struct.P zeroinitializer
@ps = global [2 x %struct.P] zeroinitializer
@bm = global %class.bm1 zeroinitializer
@lit = global { i32, %struct.P } zeroinitializer
@a = alias i32, ptr @g
@c = alias [2 x [3 x i32]], ptr @arr
@v2 = alias <4 x float>, ptr @v
@p2 = alias %struct.P, ptr @p
@ps2 = alias [2 x %struct.P], ptr @ps
@bm2 = alias %class.bm1, ptr @bm
@lit2 = alias { i32, %struct.P }, ptr @lit
@fa = alias void (i32, ptr), ptr @f
@fv = alias i32 (ptr, ...), ptr @fvar
@i = ifunc void (), ptr @res
define void @f(i32 %x, ptr %p) {
  ret void
}
define i32 @fvar(ptr %a, ...) {
  ret i32 0
}
define ptr @res() {
  ret ptr null
}
