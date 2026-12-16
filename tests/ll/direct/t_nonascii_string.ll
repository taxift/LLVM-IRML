; Characters outside ASCII in strings: café "é" (a comment keeps them)
@s = constant [3 x i8] c"é\00", section "sécé"
@t = constant [4 x i8] c"日\00", partition "p日"

module asm "; é"

define void @f() gc "é" {
  ret void
}

!llvm.x = !{!0}

!0 = !{!"é	z", !"日本"}
