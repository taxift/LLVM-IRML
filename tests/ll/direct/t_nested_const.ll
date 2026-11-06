; Struct constants as operands, with a struct member written with its type
; (section 9.5).
define { i32, { i32, i32 } } @f(i1 %c, ptr %p) {
entry:
  store { i8, { i8 } } { i8 1, { i8 } { i8 2 } }, ptr %p
  br i1 %c, label %a, label %b

a:
  br label %b

b:
  %phi = phi { i32, { i32, i32 } } [ { i32 1, { i32, i32 } { i32 2, i32 3 } }, %a ], [ { i32 4, { i32, i32 } { i32 5, i32 6 } }, %entry ]
  ret { i32, { i32, i32 } } %phi
}
