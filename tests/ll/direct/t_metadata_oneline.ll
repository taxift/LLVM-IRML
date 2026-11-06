; Several metadata definitions on one line (section 18.6).
define void @f() {
  ret void, !md !1
}

!llvm.ident = !{!0}
!0 = !{!"x"}!1 = !{!0}  !2 = !{!1, !0}
