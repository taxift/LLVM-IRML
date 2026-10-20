%struct.P = type { i32, double }
%class.bm1 = type { [64 x double] }
define void @f(ptr %p, ptr addrspace(1) %q) {
  %1 = load i32, ptr %p, align 4
  %2 = load [2 x %struct.P], ptr %p, align 8
  %3 = load <4 x float>, ptr %p, align 16
  %4 = load %class.bm1, ptr %p, align 16
  %5 = load atomic volatile i32, ptr addrspace(1) %q seq_cst, align 4
  store i32 %1, ptr %p, align 4
  store [2 x %struct.P] %2, ptr %p, align 8
  store %struct.P zeroinitializer, ptr %p, align 8
  store atomic i32 0, ptr %p release, align 4
  ret void
}
