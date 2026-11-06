; Header lines that are not of the form `name = "string"` (chapter 4): each one is
; kept as a module-level <unparsed> line (section 18.1).
source_filename ; no value
target triple ; no value
target datalayout = e-m:e
source_filename = "a.c" extra
define void @f() {
  ret void
}
