define internal fastcc noundef i32 @a() {
  ret i32 0
}
define cc10 void @b() personality ptr @pers {
  %1 = call fastcc noundef i32 @a()
  call cc10 void @b()
  call cc 10 void @b()
  %2 = invoke amdgpu_kernel noundef i32 @a() to label %ok unwind label %lp
ok:
  ret void
lp:
  %l = landingpad { ptr, i32 } cleanup
  resume { ptr, i32 } %l
}
declare spir_func void @c()
declare i32 @pers(...)
