define void @f(ptr %p, i64 %x) {
  %a = getelementptr inbounds i32, ptr %p, i64 1
  %b = getelementptr inbounds nuw i32, ptr %p, i64 1
  %c = trunc i64 %x to i32
  %d = trunc nsw nuw i64 %x to i32
  %e = add i32 1, 2
  ret void
}
