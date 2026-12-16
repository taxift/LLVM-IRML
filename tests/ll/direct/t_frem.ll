define double @f(double %a, double %b) {
  %r = frem double %a, %b
  %s = frem fast double %b, %r
  ret double %s
}

define <2 x float> @g(<2 x float> %a, <2 x float> %b) {
  %r = frem nnan nsz <2 x float> %a, %b
  ret <2 x float> %r
}
