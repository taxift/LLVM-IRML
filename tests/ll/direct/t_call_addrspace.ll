; The callee's address space (after <args>) and a returned
; `ptr addrspace(N)` (after <type>) are distinct (section 10.7).
target datalayout = "P1"

declare ptr addrspace(4) @h() addrspace(1)

define void @g() addrspace(1) {
  %x = call addrspace(1) ptr addrspace(4) @h()
  %y = call ptr addrspace(4) @h()
  ret void
}
