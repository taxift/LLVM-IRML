define void @f(ptr %ap, ptr addrspace(1) %ap1) {
  %v = va_arg ptr %ap, i32
  %w = va_arg ptr %ap, { i32, double }
  %x = va_arg ptr addrspace(1) %ap1, ptr
  ret void
}
