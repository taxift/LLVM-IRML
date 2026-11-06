; An alloca element count that is a constant expression (7.2, 9.5), and
; hexadecimal integers kept as written (section 18.6)
@d = global i8 0
define void @f(i32 %n) {
  %a = alloca i8, i64 ptrtoint (ptr @d to i64), align 16
  %b = alloca i8, i32 u0x10
  %c = alloca i8, i32 %n
  %e = alloca [u0x4 x i8], i32 4
  ret void
}
@h = global [u0x10 x i8] zeroinitializer
@k = global i32 u0x10
