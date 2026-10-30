#include <cmath>
void vsqrt(float *__restrict o, const float *a, int n) { for (int i = 0; i < n; ++i) o[i] = std::sqrt(a[i]); }
void vfabs(double *__restrict o, const double *a, int n) { for (int i = 0; i < n; ++i) o[i] = std::fabs(a[i]); }
void vfma(float *__restrict o, const float *a, const float *b, int n) { for (int i = 0; i < n; ++i) o[i] = std::fma(a[i], b[i], o[i]); }
void vfloor(float *__restrict o, const float *a, int n) { for (int i = 0; i < n; ++i) o[i] = std::floor(a[i]) + std::ceil(a[i]); }
void vexp(float *__restrict o, const float *a, int n) { for (int i = 0; i < n; ++i) o[i] = std::exp(a[i]); }
void vminmax(double *__restrict o, const double *a, const double *b, int n) { for (int i = 0; i < n; ++i) o[i] = std::fmin(a[i], b[i]) + std::fmax(a[i], b[i]); }
