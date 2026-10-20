define amdgpu_kernel void @k(ptr addrspace(1) %p) {
  ret void
}
define spir_kernel void @s() {
  ret void
}
define ptx_kernel void @x() {
  ret void
}
define internal x86_stdcallcc noundef i32 @w(i32 %a) {
  ret i32 %a
}
define bogus_lead void @c() {
  ret void
}
define dso_local newcc_2030 noundef i32 @d() {
  ret i32 0
}
define foo bar void @e() {
  ret void
}
declare spir_func void @sf()
