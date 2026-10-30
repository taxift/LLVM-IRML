// Dot products of various element types, with fma and pragma hints.
#include <cstdint>
#include <cmath>

float n05_dot_f32(const float *__restrict a, const float *__restrict b, int n) {
#pragma clang fp reassociate(on)
  float s = 0.0f;
  for (int i = 0; i < n; ++i) s = std::fma(a[i], b[i], s);
  return s;
}

double n05_dot_f64_interleave(const double *__restrict a,
                              const double *__restrict b, int n) {
#pragma clang fp reassociate(on)
  double s = 0.0;
#pragma clang loop vectorize(enable) interleave_count(2)
  for (int i = 0; i < n; ++i) s += a[i] * b[i];
  return s;
}

int32_t n05_dot_u8i8(const uint8_t *__restrict a, const int8_t *__restrict b,
                     int n) {
  int32_t s = 0;
  for (int i = 0; i < n; ++i) s += int32_t(a[i]) * int32_t(b[i]);
  return s;
}

int64_t n05_dot_i32_i64(const int32_t *__restrict a, const int32_t *__restrict b,
                        int n) {
  int64_t s = 0;
  for (int i = 0; i < n; ++i) s += int64_t(a[i]) * b[i];
  return s;
}

double n05_dot_mixed(const float *__restrict a, const int16_t *__restrict b,
                     int n) {
#pragma clang fp reassociate(on)
  double s = 0.0;
  for (int i = 0; i < n; ++i) s += double(a[i]) * double(b[i]);
  return s;
}

float n05_dot_fixed64(const float (&a)[64], const float (&b)[64]) {
#pragma clang fp reassociate(on)
  float s = 0.0f;
  for (int i = 0; i < 64; ++i) s += a[i] * b[i];
  return s;
}
