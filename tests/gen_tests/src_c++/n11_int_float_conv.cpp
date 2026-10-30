// int <-> float conversions, rounding modes via std::lround/floor, mixed math.
#include <cstdint>
#include <cmath>

void n11_i32_to_f32(float *__restrict d, const int32_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = float(s[i]) * 0.5f;
}

void n11_f32_to_i16_trunc(int16_t *__restrict d, const float *__restrict s,
                          int n) {
  for (int i = 0; i < n; ++i) d[i] = int16_t(s[i]);
}

void n11_u8_to_f64(double *__restrict d, const uint8_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = s[i] / 255.0;
}

void n11_f64_to_i64_round(int64_t *__restrict d, const double *__restrict s,
                          int n) {
  for (int i = 0; i < n; ++i) d[i] = int64_t(std::round(s[i]));
}

void n11_f32_to_u8_clamp(uint8_t *__restrict d, const float *__restrict s,
                         int n) {
  for (int i = 0; i < n; ++i) {
    float v = std::floor(s[i] * 255.0f + 0.5f);
    v = v < 0.0f ? 0.0f : (v > 255.0f ? 255.0f : v);
    d[i] = uint8_t(v);
  }
}

void n11_u64_to_f32(float *__restrict d, const uint64_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = float(s[i]);
}

void n11_f32_to_u32(uint32_t *__restrict d, const float *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = uint32_t(s[i]);
}

int64_t n11_mixed_accum(const int32_t *__restrict a, const float *__restrict w,
                        int n) {
  int64_t s = 0;
  for (int i = 0; i < n; ++i) s += int64_t(float(a[i]) * w[i]);
  return s;
}
