@i = ifunc void (), ptr @res, partition "p3"
@j = internal ifunc i32 (ptr, ...), ptr @res2
define ptr @res() {
  ret ptr null
}
define ptr @res2() {
  ret ptr null
}
