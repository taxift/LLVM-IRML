; ModuleID = 'cm.c'
source_filename = "cm.c" ; the file
; about the type
%T = type { i32 } ; trailing on type

; Function Attrs: noinline
define i32 @f(i32 %x) { ; head
entry:                 ; just a label note
  ; before add
  %a = add i32 %x, 1 ; on add -- with dashes-
  switch i32 %a, label %d [ ; table
    i32 0, label %d ; case zero
  ]
d:                     ; preds = %entry, %entry
  ret i32 %a
  ; before close
} ; close

; about g
@g = global i32 0 ; trailing g
!0 = !{} ; md
; at the end
