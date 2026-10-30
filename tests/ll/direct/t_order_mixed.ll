@g = global i32 0

define void @f() {
  store i32 1, ptr @g
  store i32 2, ptr @g
  ret void
}

uselistorder ptr @g, { 1, 0 }

declare void @h()

define void @k() {
  call void @h()
  ret void
}

declare void @j()
