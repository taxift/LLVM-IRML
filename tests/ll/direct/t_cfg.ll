define i32 @f(ptr %p, i32 %n) {
entry:
  %a = alloca i32, i32 4, align 4
  %b = alloca double, i32 %n, align 8
  %c = icmp slt i32 %n, 10
  br i1 %c, label %then, label %else
then:
  %s = sext i32 %n to i64
  %t = trunc i64 %s to i32
  %m = mul nsw i32 %t, %n
  %f1 = fmul fast double 1.0, 2.0
  %sel = select i1 %c, i32 1, i32 2
  %ev = extractvalue { i32, i8 } undef, 0
  br label %join
else:
  switch i32 %n, label %join [
    i32 0, label %then
    i32 1, label %join
  ]
join:
  %phi = phi i32 [ %m, %then ], [ 0, %else ], [ 0, %else ]
  %ld = load atomic i32, ptr %p monotonic, align 4
  fence syncscope("agent") seq_cst
  %cx = cmpxchg ptr %p, i32 0, i32 1 acq_rel monotonic
  store i32 %phi, ptr %p, align 4
  %v = insertelement <4 x float> undef, float 1.0, i32 0
  %neg = fneg double 1.0
  %fr = freeze i32 %phi
  ret i32 %phi
}
