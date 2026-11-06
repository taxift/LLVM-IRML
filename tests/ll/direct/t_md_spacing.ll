; Metadata written in place with spacing that the IR printer does not
; write (section 18.6): the IR printer's spacing in <value>.
define void @f(ptr %p) !prof !{ !"function_entry_count" ,  i64 7 } {
  store i32 1, ptr %p, !m !{!"x" , !{ } , !{!"y"}}
  ret void
}
