%pk = type <{ i8, i32 }>
@s = private constant [3 x i8] c"ab\00", align 1
define i32 @f(ptr %p, i32 %a) personality ptr @pers {
entry:
  %r = add i32 %a, %a
  call void @g(i32 1, i32 1)
  %gp = getelementptr inbounds [10 x [6 x double]], ptr %p, i64 0, i64 3, i64 4
  %sv = shufflevector <4 x float> undef, <4 x float> undef, <4 x i32> zeroinitializer
  %ev = extractvalue { i32, i8 } undef, 0
  %cx = cmpxchg ptr %p, i32 0, i32 1 acq_rel monotonic
  %iv = invoke i32 @k(i32 %a)
          to label %ok unwind label %lp
ok:
  switch i32 %a, label %done [
    i32 0, label %ok
    i32 1, label %done
  ]
lp:
  %l = landingpad { ptr, i32 } cleanup
  resume { ptr, i32 } %l
done:
  %ph = phi i32 [ %a, %ok ], [ %a, %ok ]
  ret i32 %ph
}
declare void @g(i32, i32)
declare i32 @k(i32)
declare void @pers(...)
!0 = !{i32 7, !"Dwarf Version", i32 5}
!llvm.module.flags = !{!0}
