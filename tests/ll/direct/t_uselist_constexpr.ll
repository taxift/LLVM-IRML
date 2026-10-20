; A uselistorder value that is a constant expression (6.5, 9.5)
@a = global [4 x i1] zeroinitializer
@b = global ptr getelementptr ([4 x i1], ptr @a, i64 0, i64 2)
@c = global ptr getelementptr ([4 x i1], ptr @a, i64 0, i64 2)
@d = global ptr getelementptr ([4 x i1], ptr @a, i64 0, i64 2)
uselistorder ptr getelementptr ([4 x i1], ptr @a, i64 0, i64 2), { 2, 0, 1 }
