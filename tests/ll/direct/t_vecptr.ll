define <2 x ptr addrspace(1)> @f(<2 x ptr addrspace(1)> %p) {
  %v = getelementptr i8, <2 x ptr addrspace(1)> %p, i64 1
  ret <2 x ptr addrspace(1)> %v
}
