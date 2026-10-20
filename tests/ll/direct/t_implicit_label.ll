; Blocks without a label line take the next number (LangRef: implicit
; numbered label): %0 is the argument, %1 the entry block.  `; <label>:9`
; is only a comment.
define void @f(ptr, i1 %c) {
  br i1 %c, label %2, label %3

  br label %3
; <label>:9
  ret void
}

; Value-producing instructions without `%x =` take numbers too.
define i32 @unnamed(i32, i32) {
  add i32 %0, %1
  br label %4

  ret i32 %3
}
