$c = comdat any
$g2 = comdat any
@g = dso_local global i32 0, section ".data.x", partition "p1", code_model "large", no_sanitize_address, comdat($c), align 4, !dbg !0 #0
@g2 = global i32 1, no_sanitize_hwaddress, sanitize_memtag, sanitize_address_dyninit, comdat, align 4, !dbg !0, !type !1
@g3 = internal constant [2 x i8] c"ab", align 1
@g4 = global i32 2, bogus_item "x"
attributes #0 = { "k"="v" }
!0 = !{}
!1 = !{}
