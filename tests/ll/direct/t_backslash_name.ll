@"a\\b" = global i32 0
@"c\5Cd\22e" = global ptr @"a\\b"

define void @"f\\g"(ptr %"p\\q") {
"l\\m":
  store i32 1, ptr %"p\\q", align 4
  ret void
}
