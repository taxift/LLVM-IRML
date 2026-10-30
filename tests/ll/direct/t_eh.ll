module asm "nop"
module asm ".globl foo; x"
$c = comdat any
$"q x" = comdat nodeduplicate
define void @f() personality ptr @p {
entry:
  invoke void @g() to label %ok unwind label %sw
ok:
  ret void
sw:
  %cs = catchswitch within none [label %h, label %h2] unwind label %cl
h:
  %cp = catchpad within %cs [ptr null, i32 64, ptr null]
  catchret from %cp to label %ok
h2:
  %cp2 = catchpad within %cs []
  catchret from %cp2 to label %ok
cl:
  %cl1 = cleanuppad within none []
  cleanupret from %cl1 unwind to caller
}
define void @f2() personality ptr @p {
entry:
  invoke void @g() to label %ok unwind label %cl
ok:
  ret void
cl:
  %c = cleanuppad within none [i32 1]
  cleanupret from %c unwind label %sw
sw:
  %cs = catchswitch within none [label %h] unwind to caller
h:
  %cp = catchpad within %cs []
  catchret from %cp to label %ok
}
declare void @g()
declare i32 @p(...)
