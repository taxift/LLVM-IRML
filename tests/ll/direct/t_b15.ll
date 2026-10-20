declare !dbg !5 void @d(i32)
declare !dbg !6 dso_local noundef i32 @e(ptr noundef) #0
define hhvmcc void @f() {
  call hhvm_ccc void @g()
  call newcc_2030 void @g()
  %1 = call fastcc bogus noundef i32 @k()
  call void @g()
  ret void
}
declare hhvm_ccc void @g()
declare i32 @k()
attributes #0 = { nounwind }
!5 = !{}
!6 = !{}
