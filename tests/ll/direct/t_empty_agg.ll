; Empty aggregate constants: LLVM 18.1 prints `[]` as `undef` and `{}` /
; `<{}>` as `zeroinitializer`; the XML is that of the printed form (section 7.6).
@a = global [0 x i32] []
@b = global {} {}
@c = global <{}> <{}>
@d = global { [0 x i8], i32 } { [0 x i8] [], i32 1 }

define void @f(ptr %x) {
  store [0 x i32][], ptr %x
  store {}{}, ptr %x
  ret void
}
