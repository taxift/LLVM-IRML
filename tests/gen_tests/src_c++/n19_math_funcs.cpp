// std:: math functions in loops: fma, sqrt, floor, round, copysign, abs, min/max.
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <algorithm>

void n19_fma(float *__restrict d, const float *__restrict a,
             const float *__restrict b, const float *__restrict c, int n) {
  for (int i = 0; i < n; ++i) d[i] = std::fma(a[i], b[i], c[i]);
}

void n19_sqrt(double *__restrict d, const double *__restrict a, int n) {
  for (int i = 0; i < n; ++i) d[i] = std::sqrt(a[i]);
}

void n19_floor_round(float *__restrict f, float *__restrict r,
                     const float *__restrict a, int n) {
  for (int i = 0; i < n; ++i) { f[i] = std::floor(a[i]); r[i] = std::round(a[i]); }
}

void n19_trunc_ceil_rint(double *__restrict d, const double *__restrict a,
                         int n) {
  for (int i = 0; i < n; ++i)
    d[i] = std::trunc(a[i]) + std::ceil(a[i]) + std::rint(a[i]);
}

void n19_copysign(float *__restrict d, const float *__restrict mag,
                  const float *__restrict sgn, int n) {
  for (int i = 0; i < n; ++i) d[i] = std::copysign(mag[i], sgn[i]);
}

void n19_fabs_fminmax(double *__restrict d, const double *__restrict a,
                      const double *__restrict b, int n) {
  for (int i = 0; i < n; ++i)
    d[i] = std::fabs(std::fmin(a[i], b[i]) - std::fmax(a[i], b[i]));
}

void n19_int_abs_minmax(int32_t *__restrict d, const int32_t *__restrict a,
                        const int32_t *__restrict b, int n) {
  for (int i = 0; i < n; ++i)
    d[i] = std::max(std::abs(a[i]), std::min(a[i], b[i]));
}

void n19_llabs_i64(int64_t *a, int n) {
  for (int i = 0; i < n; ++i) a[i] = std::llabs(a[i]);
}

void n19_rsqrt_norm(float *__restrict x, float *__restrict y, int n) {
  for (int i = 0; i < n; ++i) {
    float inv = 1.0f / std::sqrt(x[i] * x[i] + y[i] * y[i] + 1e-12f);
    x[i] *= inv; y[i] *= inv;
  }
}

void n19_sin_libcall(float *__restrict d, const float *__restrict a, int n) {
  // libm call without a vector library: expect a "call cannot be vectorized" remark
  for (int i = 0; i < n; ++i) d[i] = std::sin(a[i]);
}
