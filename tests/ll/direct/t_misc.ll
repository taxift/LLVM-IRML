; ModuleID = 'm'
source_filename = "m.c"
target triple = "x86_64-pc-linux-gnu"
module asm "nop"
$cd = comdat any
%s1 = type { i32, i8 }
%op = type opaque
%pk = type <{ i8, i32 }>
define void @g(ptr byval(%s1) align 8 %x, i32 zeroext %y) {
  %1 = getelementptr inbounds [10 x [6 x double]], ptr %x, i64 0, i64 3, i64 4
  %2 = tail call i32 @k(i32 noundef 1) #1
  %3 = shufflevector <4 x float> undef, <4 x float> undef, <4 x i32> zeroinitializer
  unreachable
}
declare i32 @k(i32) #1
attributes #1 = { "no-trapping-math"="true" nounwind }
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !DILocation(line: 12, column: 5, scope: !0)
!2 = !DIExpression(DW_OP_plus_uconst, 4)
