define void @f(ptr %p) personality ptr @pers {
entry:
  call fastcc void @g()
  call cc 10 void @g()
  %1 = call noundef i32 @k()
  call addrspace(1) void @g1()
  %2 = call fastcc noundef zeroext addrspace(1) i8 @z1()
  %3 = tail call spir_func noundef i32 (ptr, ...) @printf(ptr noundef %p, i32 1) #0 [ "deopt"() ], !dbg !5
  %4 = invoke fastcc noundef i32 @k() #0 to label %ok unwind label %lp
ok:
  callbr cc 11 void asm "", "!i"() to label %done [label %ok]
lp:
  %l = landingpad { ptr, i32 } cleanup
  resume { ptr, i32 } %l
done:
  ret void
}
declare void @g()
declare i32 @k()
declare i8 @z()
declare void @g1() addrspace(1)
declare i8 @z1() addrspace(1)
declare i32 @printf(ptr, ...)
declare void @pers(...)
attributes #0 = { nounwind }
!5 = !{}
