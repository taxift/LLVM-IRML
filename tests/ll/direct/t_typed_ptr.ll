; Typed pointers are read by the LLVM 18.1 IR parser as ptr, but they are
; not LLVM 18.1 IR: the converter stops with an error (section 7.3, section 18.5).
%struct.Node = type { %struct.Node*, i8 addrspace(1)* }

define i32* @f(i32* %p) {
  %q = getelementptr i32, i32* %p, i64 1
  ret i32* %q
}
