%struct.P = type { i32, double }
%struct.Pk = type <{ i8, i32 }>
@g2 = global { i32, double } { i32 1, double 2.0 }
@p = global %struct.P { i32 1, double 2.0 }
@n = global { i32, { i8, [2 x i16] }, %struct.P } { i32 1, { i8, [2 x i16] } { i8 2, [2 x i16] [i16 3, i16 4] }, %struct.P { i32 5, double 6.0 } }
@pk = global <{ i8, i32 }> <{ i8 1, i32 2 }>
@pk2 = global %struct.Pk <{ i8 1, i32 2 }>
@z = global %struct.P zeroinitializer
@vt = constant { [3 x ptr] } { [3 x ptr] [ptr null, ptr @f, ptr @f] }
@m = global { i32, [4 x i8] } { i32 1, [4 x i8] zeroinitializer }
@s = global { [3 x i8], i32 } { [3 x i8] c"ab\00", i32 7 }
declare void @f()
