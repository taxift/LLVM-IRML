; Names quoted without need, and a name with `$` written without quotes,
; are written as the IR printer writes them (section 18.6).
%"pair" = type { i32, i32 }
$"grp" = comdat any
@"g" = global %"pair" zeroinitializer, comdat($"grp")
@a$b = global i32 0
@"\41bc" = global i32 1

define i32 @"f"(i32 %"x") {
"entry":
  %"y" = add i32 %"x", 1
  br label %"next"

"next":                                           ; preds = %"entry"
  %z = load i32, ptr @a$b, align 4
  ret i32 %"y"
}
