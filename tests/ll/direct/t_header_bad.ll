; Header lines that are not of the form `name = "string"` (4 章): each one is
; kept as a module-level <unparsed> line (14.1 節).
source_filename ; no value
target triple ; no value
target datalayout = e-m:e
source_filename = "a.c" extra
define void @f() {
  ret void
}
