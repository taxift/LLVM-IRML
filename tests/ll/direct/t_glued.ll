; No space between the opcode and what follows, a label and code on one
; line, and two instructions on one line (section 18.6).
define <4 x float> @g(<4 x float> %a, ptr %p) {
entry: %x = fmul<4 x float> %a, %a
  %y = fadd <4 x float> %x, %x    %z = fsub <4 x float> %y, %x
  %m = alloca[4 x i32], align 4
  ret<4 x float> %z
}

define void @label_after(i1 %c) {
  br i1 %c, label %a, label %b
a:
  br label %b b:
  ret void
}
