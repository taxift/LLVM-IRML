@fmt = constant [3 x i8] c"%d\00"
@g = global i8 0
@b = alias i8, getelementptr (i8, ptr @g, i64 1)
define void @f(i32 %n, ptr %ap) personality ptr @p {
  %s = sext i32 %n to i64
  %c = call i32 (ptr, ...) @printf(ptr @fmt, i32 1)
  call void asm sideeffect "nop", ""()
  %v = va_arg ptr %ap, i32
  %r = callbr i32 asm "", "=r,r,!i,!i"(i32 %n) #1 to label %y [label %x, label %z]
x:
  ret void
y:
  ret void
z:
  invoke void @gg() to label %x unwind label %lpad
lpad:
  %lp = landingpad { ptr, i32 } cleanup
  ret void
}
declare i32 @printf(ptr, ...)
declare i32 @p(...)
declare void @gg()
attributes #0 = { noinline nounwind memory(argmem: readwrite) "frame-pointer"="all" "uniform-work-group-size" }
