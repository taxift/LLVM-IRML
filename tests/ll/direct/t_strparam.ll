declare "r"="1" ptr @g(ptr "foo" "k"="v" noundef, i32 "x")
define "rk" ptr @f(ptr "foo" "k"="v" noundef %p, i32 "x" %n) {
  %r = call "rr" ptr @g(ptr "foo" "k"="v" noundef %p, i32 "x" %n)
  ret ptr %r
}
