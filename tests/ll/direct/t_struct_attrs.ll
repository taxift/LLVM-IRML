; Attributes whose arguments are decomposed (6.3, 6.4, 13)
%T = type { i32, i8 }
declare void @f(ptr byval(%T) align 4, ptr sret({ i64, i64 }) %r, i64 %n) #1
declare nofpclass(3) float @g(float nofpclass(snan qnan inf) %x) #2
declare void @llvm.x(ptr)
define void @h(ptr %p, i64 %n) #0 {
  call void @f(ptr byval(%T) %p, ptr sret({ i64, i64 }) %p, i64 %n) #3
  call void asm "", "=*m"(ptr elementtype(<8 x i32>) %p)
  call void @llvm.x(ptr elementtype(void (i32, ...)) %p)
  ret void
}
attributes #0 = { memory(argmem: read, inaccessiblemem: write) allocsize(1) vscale_range(1,0) allockind("free") }
attributes #1 = { allockind("uninitialized,alloc") allocsize(2) vscale_range(2) }
attributes #2 = { memory(read, argmem: readwrite) }
attributes #3 = { memory(argmem: read) }
