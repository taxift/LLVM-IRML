define void @f(ptr %p) personality ptr @pers {
  %1 = invoke i32 @k(i32 1) #0 [ "deopt"(i32 3) ]
          to label %ok unwind label %lp   ; continued on this line
ok:
  ret void
lp:
  %2 = landingpad { ptr, i32 } cleanup
  resume { ptr, i32 } %2
}
declare i32 @k(i32) #0
declare void @pers()
attributes #0 = { nounwind }
