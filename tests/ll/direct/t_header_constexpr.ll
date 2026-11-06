; Constant expressions with keywords before '(' in prefix, personality,
; prologue and landingpad clauses (6.3, 9.5, 10.14)
@g = global i8 0
@ti = constant i8 0
declare i32 @__gxx_personality_v0(...)
declare void @h()
define void @f() prefix i1 icmp eq (ptr @g, ptr @ti) personality ptr getelementptr inbounds (i8, ptr @g, i64 1) {
  ret void
}
define void @k() personality ptr @__gxx_personality_v0 {
  invoke void @h() to label %a unwind label %b
a:
  ret void
b:
  %l = landingpad { ptr, i32 } catch ptr getelementptr inbounds (i8, ptr @ti, i64 1) filter [1 x ptr] [ptr @ti]
  ret void
}
define void @m() prologue ptr dso_local_equivalent @h {
  ret void
}
