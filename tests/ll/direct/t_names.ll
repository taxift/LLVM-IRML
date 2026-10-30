%class.bm1 = type { [64 x double] }
%struct.P = type { i32, double }
%struct.Q = type { [2 x %struct.P], i8, { [4 x i32] } }
@g = global %class.bm1 zeroinitializer
@ps = global [2 x %struct.P] zeroinitializer
define void @f(ptr %p) {
  %1 = alloca %class.bm1, align 16
  %2 = getelementptr inbounds %class.bm1, ptr %1, i64 0, i32 0, i64 5
  %3 = load %struct.P, ptr %p, align 8
  store [2 x %struct.P] zeroinitializer, ptr %p, align 8
  %4 = alloca { [4 x i32] }, align 4
  ret void
}
