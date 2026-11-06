; A keyword glued to the next token, and a hexadecimal array length (section 18.6)
@a = global [u0x10 x i8] zeroinitializer

define <4 x double> @f(<4 x double> %x, <4 x double> %y) {
  %m = fmul nsz<4 x double> %x, %y
  %n = fneg fast<4 x double> %m
  %p = alloca [u0x4 x i32], align 4
  ret <4 x double> %n
}
