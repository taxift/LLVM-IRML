define ptr @f(ptr addrspace(1) %p, ptr %r) {
  %q = addrspacecast ptr addrspace(1) %p to ptr
  %s = addrspacecast ptr %r to ptr addrspace(3)
  ret ptr %q
}
