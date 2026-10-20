define void @f(ptr %p) {
  %v = load ptr addrspace(1), ptr %p, align 8
  ret void
}
