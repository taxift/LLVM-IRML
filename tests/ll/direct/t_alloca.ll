define void @f(i32 %n) {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4, addrspace(5)
  %3 = alloca swifterror ptr, align 8
  %4 = alloca inalloca i32, align 4
  %5 = alloca i32, i64 1, align 4
  %6 = alloca double, i32 %n, align 8
  %7 = alloca [3 x i32], i32 4, align 4
  %8 = alloca inalloca i32, i64 4, align 4, addrspace(5)
  ret void
}
