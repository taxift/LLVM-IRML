; A global variable without an initializer whose linkage is neither
; external nor extern_weak is converted as written and reported by
; --strict (11, 14.4).  @v and @w are reported; @e, @x and @ok are not.
@v = dllimport global i32
@w = internal constant [2 x i32]
@e = external global i32
@x = extern_weak global i32
@ok = global i32 1
