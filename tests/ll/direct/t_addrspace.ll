define void @f(ptr addrspace(1) %p, ptr addrspace(3) noundef %s) {
  %v = load i32, ptr addrspace(1) %p, align 4
  store i32 %v, ptr addrspace(3) %s, align 4
  %q = getelementptr inbounds i32, ptr addrspace(1) %p, i64 1
  %pp = load ptr addrspace(1), ptr addrspace(1) %p, align 8
  %a = atomicrmw add ptr addrspace(1) %p, i32 1 seq_cst, align 4
  %c = addrspacecast ptr addrspace(1) %p to ptr
  call void @g(ptr addrspace(1) %p)
  %n = load i32, ptr %c, align 4
  ret void
}
declare void @g(ptr addrspace(1))
