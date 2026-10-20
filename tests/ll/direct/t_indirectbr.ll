define void @f(ptr %p, ptr addrspace(1) %q) {
entry:
  indirectbr ptr %p, [label %a, label %b]
a:
  indirectbr ptr addrspace(1) %q, [label %b]
b:
  indirectbr ptr %p, []
}
