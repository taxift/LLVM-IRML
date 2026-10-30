; Tokens written without the space the IR printer puts between them
; (14.6 節).
define <4 x i16> @f(<4x i16> %a, [2x i8] %b) {
  %x = xor <4 x i16> %a, < i16 -1, i16-1, i16 -1, i16-1 >
  ret <4 x i16> %x
}
