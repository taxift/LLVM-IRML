; A comment-only line before a block label goes right before that <block> (3.1)
define void @f() {
entry:
  br label %next
; before next
next:
  ret void
}
