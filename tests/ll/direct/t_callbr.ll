define void @f(i32 %v) personality ptr @pers {
entry:
  callbr void asm "", "r,!i"(i32 1) to label %y [label %x]
x:
  %r = callbr i32 asm "", "=r,r,!i,!i"(i32 %v) #1
          to label %y [label %x, label %z]
y:
  callbr void asm "", ""() to label %z []
z:
  %i = invoke i32 @k(i32 %v) #1 to label %y unwind label %lp
lp:
  %l = landingpad { ptr, i32 } cleanup
  resume { ptr, i32 } %l
}
declare i32 @k(i32)
declare i32 @pers(...)
attributes #1 = { nounwind }
