source_filename = "s.c"

@v = global i32 0

define void @f() { ; S01 trail header
  ; S02 between header and first instr
  ret void
}

define void @g() { ; S03 trail header with label
; S04 comment-only between header and label
entry:
  ret void
}

; S06 before summary
  ; S06b indented -- with dashes-
^0 = module: (path: "s.o", hash: (0, 0, 0, 0, 0)) ; S07 trail summary -- dashes
; S07b between entries
^1 = gv: (name: "v", summaries: (variable: (module: ^0, flags: (linkage: external, visibility: default, notEligibleToImport: 0, live: 0, dsoLocal: 0, canAutoHide: 0), varFlags: (readonly: 0, writeonly: 0, constant: 0)))) ; guid = 5
; S08 at end after summary
