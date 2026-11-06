; A global variable without an initializer whose linkage is neither
; external nor extern_weak is wrong IR: the conversion is aborted with
; exit code 1 (chapter 11, section 18.5).  @v and @w are wrong; @e, @x and
; @ok are not.
@v = dllimport global i32
@w = internal constant [2 x i32]
@e = external global i32
@x = extern_weak global i32
@ok = global i32 1
