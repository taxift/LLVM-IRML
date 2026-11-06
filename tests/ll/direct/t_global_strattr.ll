; String attributes written directly on a global variable: the IR printer
; writes them as a group #N instead, so they are reported in <unparsed>
; (chapter 11).
@g1 = global i32 7 "key" = "value" "key2"="value2"
@g2 = global i32 2, align 4 "key3"="value3"
@g3 = global [3 x i8] c"abc", section ".data.x"
@g4 = global i32 2, align 4 "key5"="value5" #0

attributes #0 = { "s"="t" }
