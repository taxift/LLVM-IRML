define void @f(ptr addrspace(1) %p) {
  %cx = cmpxchg weak volatile ptr addrspace(1) %p, i32 0, i32 1 syncscope("agent") acq_rel monotonic, align 4
  ret void
}
