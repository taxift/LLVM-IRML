@0 = private constant i32 1

define internal i32 @1() {
  %v = load i32, ptr @0
  ret i32 %v
}

@2 = private constant ptr @1
