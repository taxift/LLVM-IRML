; Several metadata definitions on one line (14.6 節).
define void @f() {
  ret void, !md !1
}

!llvm.ident = !{!0}
!0 = !{!"x"}!1 = !{!0}  !2 = !{!1, !0}
