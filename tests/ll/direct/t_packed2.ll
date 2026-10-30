%struct.Pk = type <{ i8, i32 }>
%struct.N = type { i8, i32 }
%struct.H = type opaque
%struct.Q = type { %struct.Pk, [2 x %struct.Pk] }
@g = global %struct.Pk zeroinitializer
@a = alias %struct.Pk, ptr @g
define void @f(ptr %p) {
  %1 = alloca %struct.Pk, align 1
  %2 = alloca %struct.N, align 4
  %3 = getelementptr inbounds %struct.Pk, ptr %p, i64 0, i32 1
  %4 = load [2 x %struct.Pk], ptr %p, align 1
  %5 = alloca <{ i8, i32 }>, align 1
  ret void
}
