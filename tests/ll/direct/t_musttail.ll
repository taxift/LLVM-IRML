define i32 @v(i32 %a, ...) {
  %r = musttail call i32 (i32, ...) @v(i32 %a, ...)
  ret i32 %r
}
