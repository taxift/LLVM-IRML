; Module-level statements continued on the next line (section 18.6): a global
; that stops before its type or initializer, a `declare` without its `@`
; name, a statement ending with `,`, an open bracket, or a name alone
; continues on the next line.
@g = global i32
  0, align 4
@h = external global
  i32
@k = constant [2 x i32]
  [i32 1, i32 2]
@a = alias i32,
  ptr @g
@z = global ptr
  @g
@q
  = global i32 3
declare
  void @f2(i32)
attributes #0 = { nounwind
  }
