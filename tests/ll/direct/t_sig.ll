$cd = comdat any
$g = comdat any
@p = global i8 0
@md = global i8 0

define void @f() section ".text.hot" comdat($cd) align 16 gc "statepoint-example" prefix i32 7 prologue ptr @p personality ptr @__gxx_personality_v0 {
  ret void
}

define dso_local noundef i32 @main(i32 noundef %argc) local_unnamed_addr #0 !dbg !8 {
  ret i32 0
}

define internal fastcc void @g() unnamed_addr addrspace(1) #1 comdat {
  ret void
}

define cc 10 void @h() prologue <{ i8, i8, ptr }> <{ i8 235, i8 8, ptr @md }> personality ptr bitcast (ptr @p to ptr) {
  ret void
}

declare noundef i32 @k(i32 noundef) #0
declare i32 @__gxx_personality_v0(...)
attributes #0 = { nounwind }
attributes #1 = { nounwind memory(argmem: readwrite) }
!8 = !{}
