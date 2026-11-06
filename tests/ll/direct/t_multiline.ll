; Statements split over lines, as hand-written IR may be (section 18.6).
target datalayout =
  "e-m:e-i64:64-f80:128-n8:16:32:64-S128"

%struct.S = type { i32,
                   i64 }   ; two lines

@g = global %struct.S { i32 1,
  i64 2 }

declare { i32, i32 }
  @two_lines(i32, i32)

define i32 @header(i32 %a,
                   i32 %b)
{
entry:
  %s = add i32 %a,
           %b
  call void asm sideeffect "nop
    nop", ""()
  ret i32 %s
}

define void @one_line() { ret void }

!llvm.named = !{!0,
                !1}
!0 = !{i32 1}
!1 = !{!"a",
       !"b"}
