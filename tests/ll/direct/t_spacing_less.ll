; Statements written with fewer or more spaces than the IR printer writes
; (section 18.6): the XML is that of the printed form
%T = type < { i32, < { i8 } > } >
@g=global i32 0
@h=constant [2 x i8]c"ab",section".x",align 1
@p = addrspace ( 1 ) global i32 0
@t = thread_local ( initialexec ) global i32 0
@s = global %T < { i32 1, < { i8 } > < { i8 2 } > } >
declare void @f(i32,ptr)
define i32 @k(i32%a,ptr%p)personality ptr@f{
entry:
  %x=add nsw i32%a,1
  %c=tail call i32@k(i32%x,ptr%p)#0,!m!0
  %q=getelementptr inbounds%T,ptr%p,i64 0,i32 1
  %r=add i64 ptrtoint(ptr blockaddress(@k,%next)to i64),1
  invoke void@f(i32 1,ptr null)
          to label%next unwind label%lp
next:
  call void asm sideeffect"nop",""()
  ret i32%c
lp:
  %l=landingpad{ptr,i32}cleanup
  ret i32 0
}
attributes#0={nounwind memory ( none )}
!0=!{}
