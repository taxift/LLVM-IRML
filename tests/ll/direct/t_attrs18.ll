%struct.S = type { i32 }
declare void @g(ptr sret(%struct.S), ptr byval(%struct.S) align 4, ptr byref(i32), ptr preallocated(i32), ptr inalloca(i32))
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1 immarg)
declare noalias nonnull dereferenceable(8) ptr @alloc(i64 allocalign, ptr allocptr) #2
define ptr @ret(ptr returned %r) {
  call void asm "", "=*m"(ptr elementtype(i32) %r)
  ret ptr %r
}
define noundef zeroext i8 @f(i8 signext %a, i32 inreg %b, ptr nest %n, ptr noalias nocapture nofree readonly %p, ptr nonnull dereferenceable(16) %d, ptr dereferenceable_or_null(4) %dn, ptr swiftself %ss, ptr swiftasync %sa, ptr swifterror %se, ptr readnone %rn, ptr writeonly %wo, ptr writable dead_on_unwind %wd, float nofpclass(nan inf) %x, ptr align 16 %al) #0 {
  ret i8 0
}
define void @h() #1 {
  ret void
}
attributes #0 = { alignstack=16 coro_only_destroy_when_complete optdebug nounwind }
attributes #2 = { allockind("alloc,zeroed") allocsize(0) }
attributes #1 = { "key"="" "denormal-fp-math"="ieee,ieee" uwtable(sync) vscale_range(1,16) memory(argmem: readwrite) }
