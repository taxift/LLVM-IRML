; An unknown word (`iXLen`, a placeholder that llvm/test substitutes with
; `i32` or `i64` before llvm-as sees the file) is used where a type is
; written.  The converter does not know it as a type, so the word and the
; value after it end up together in the text of one <value> element, with a
; space between them.  The delimiter check (section 3.2) finds the space, and the
; converter stops with exit code 2 without writing XML (section 1.1, section 18.5).
; llvm-as does not accept this file.
declare i64 @g(iXLen)

define i64 @f(iXLen %x) {
  %r = call i64 @g(iXLen %x)
  ret i64 %r
}
