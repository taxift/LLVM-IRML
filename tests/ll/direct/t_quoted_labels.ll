; Quoted block names with spaces and brackets in switch, invoke, callbr,
; catchswitch, catchpad and catchret.
declare i32 @__gxx_personality_v0(...)
declare void @g()

define void @f(i32 %n) personality ptr @__gxx_personality_v0 {
entry:
  switch i32 %n, label %"<bb 5>" [
    i32 1, label %"<L 1>.i"
    i32 2, label %"a [b]"
  ]

"<L 1>.i":
  invoke void @g() to label %"ok 1" unwind label %"lp [x]"

"a [b]":
  callbr void asm "", "!i"() to label %"ft a" [label %"in b"]

"ft a":
  ret void

"in b":
  ret void

"ok 1":
  ret void

"<bb 5>":
  ret void

"lp [x]":
  %cs = catchswitch within none [label %"h c"] unwind to caller

"h c":
  %"p q" = catchpad within %cs []
  catchret from %"p q" to label %"ok 1"
}
