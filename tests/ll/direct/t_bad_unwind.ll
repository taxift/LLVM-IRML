; unwind followed by neither "to caller" nor "label %bb" (wrong input, section 10.14, section 18.5)
define void @f() personality ptr null {
entry:
  %cs = catchswitch within none [label %h] unwind to nowhere
h:
  %cp = catchpad within %cs []
  catchret from %cp to label %x
x:
  ret void
}
