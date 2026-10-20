#include <arm_sve.h>
svfloat32_t addv(svfloat32_t a, svfloat32_t b) { return svadd_f32_x(svptrue_b32(), a, b); }
void vadd(float *a, const float *b, int n) { for (int i = 0; i < n; i++) a[i] += b[i]; }
