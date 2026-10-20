@fv = global <4 x i32> zeroinitializer
define void @f() {
  %1 = alloca <vscale x 4 x i32>, align 16
  %2 = alloca <4 x i32>, align 16
  %3 = alloca [2 x <vscale x 2 x double>], align 16
  ret void
}
