; The value of named metadata is always `!{ ... }` (section 13.1); any
; other value is wrong IR and the conversion is aborted (section 14.5).
; !llvm.ok is fine; !llvm.bad is not.
!llvm.ok = !{!0}
!llvm.bad = !"not a tuple"
!0 = !{i32 1}
