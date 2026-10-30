define void @f(ptr %p) personality ptr @pers {
entry:
  call void @h() #0 [ "deopt"(i32 0) ]
  call void @h() [ "deopt"(i32 1, ptr %p), "gc-live"() ], !dbg !5
  %1 = invoke i32 @k(i32 1) #0 [ "deopt"(i32 3) ]
          to label %ok unwind label %lp
ok:
  callbr void asm "", "!i"() [ "deopt"(i32 2) ] to label %done [label %ok]
lp:
  %l = landingpad { ptr, i32 } cleanup
  resume { ptr, i32 } %l
done:
  ret void
}
declare void @h()
declare i32 @k(i32)
declare void @pers(...)
attributes #0 = { nounwind }
!5 = !{}
