; <unparsed> keeps the text as written, before the spacing and name
; rewrites (section 18.2, section 18.6).
declare void @"h"()
@g = global i32 0, section".x"  "a"  =  "b"
define void @f() {
entry:
  call void @h() memory ( none )  nounwind
  call void@"h"()nounwind  "k"="v"
  ret void
}
