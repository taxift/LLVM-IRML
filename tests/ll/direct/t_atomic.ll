define void @f(ptr %p) {
  %ld = load atomic i32, ptr %p syncscope("agent") acquire, align 4
  fence syncscope("agent") seq_cst
  %cx = cmpxchg ptr %p, i32 0, i32 1 syncscope("agent") acq_rel monotonic, align 4
  %rmw = atomicrmw add ptr %p, i32 1 syncscope("agent") seq_cst, align 4
  ret void
}
