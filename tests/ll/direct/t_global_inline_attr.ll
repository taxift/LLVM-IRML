; Non-string attributes written after a global without a comma (chapter 11):
; reported as <unparsed>, never read as the initializer
@g = external global i32 align 4
@a = global i32 0 align 4
@b = global i32 1, align 4
