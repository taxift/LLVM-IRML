%struct.Pk = type <{ i8, i32 }>
@g = global <{ i8, i32 }> <{ i8 1, i32 2 }>
define void @f(ptr %p) {
  %1 = alloca <{ i8, i32 }>, align 1
  %2 = alloca { i8, i32 }, align 4
  %3 = alloca [2 x <{ i8, <{ i16, i8 }> }>], align 1
  %4 = load <{ i8, i32 }>, ptr %p, align 1
  %5 = alloca %struct.Pk, align 1
  ret void
}
