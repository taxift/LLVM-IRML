; Function attributes written directly (not as #N) on a define, declare
; and call: the IR printer never writes them, so they are reported in
; <unparsed> (section 6.3, section 10.7, chapter 18).
declare i32 @__gxx_personality_v0(...)

define void @f() minsize nounwind "frame-pointer"="all" "k" personality ptr @__gxx_personality_v0 {
  %c = call i32 @g() nounwind "a"="b" #0
  call void @h() memory(none) "x" = "y" [ "deopt"() ]
  invoke void @h() #0 noreturn to label %ok unwind label %lp

ok:
  ret void

lp:
  %l = landingpad { ptr, i32 } cleanup
  ret void
}

declare i32 @g() noreturn "x"
declare void @h()

attributes #0 = { nounwind "s" = "t" }
