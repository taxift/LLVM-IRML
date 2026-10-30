@g = global i32 0
@ba1 = global ptr blockaddress(@f, %bb)
@ba2 = global ptr blockaddress(@f, %bb)
@fp1 = global ptr @f
@fp2 = global ptr @f
@fp3 = global ptr @f

define void @f(ptr %p, i1 %c) {
entry:
  %a = load i32, ptr %p, align 4
  %b = load i32, ptr %p, align 4
  store i32 %a, ptr @g, align 4
  store i32 %b, ptr @g, align 4
  br i1 %c, label %bb, label %bb

bb:
  ret void

; uselistorder directives
  uselistorder ptr %p, { 1, 0 }
  uselistorder label %bb, { 2, 0, 1 }
}

define void @h() {
  ret void
}

; uselistorder directives
uselistorder ptr @g, { 1, 0 }
uselistorder ptr @f, { 3, 0, 1, 2 }
uselistorder_bb @f, %bb, { 1, 2, 0 }
