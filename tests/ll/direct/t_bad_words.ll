; Wrong input that must not be taken silently (chapter 18): a calling convention
; on a global, and #N on an instruction other than a call
@g = fastcc global i32 0
define void @f() {
  %a = add i32 1, 2 #0
  ret void
}
attributes #0 = { nounwind }
