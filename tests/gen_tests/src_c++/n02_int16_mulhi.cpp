// i16/u16 kernels: high-half multiply, fixed-point Q15, min/max reductions.
#include <cstdint>
#include <algorithm>

void n02_mulhi_i16(int16_t *__restrict d, const int16_t *__restrict a,
                   const int16_t *__restrict b, int n) {
  for (int i = 0; i < n; ++i)
    d[i] = int16_t((int32_t(a[i]) * int32_t(b[i])) >> 16);
}

void n02_mulhi_u16(uint16_t *__restrict d, const uint16_t *__restrict a,
                   const uint16_t *__restrict b, int n) {
  for (int i = 0; i < n; ++i)
    d[i] = uint16_t((uint32_t(a[i]) * uint32_t(b[i])) >> 16);
}

void n02_q15_mul_round(int16_t *__restrict d, const int16_t *__restrict a,
                       const int16_t *__restrict b, int n) {
  for (int i = 0; i < n; ++i) {
    int32_t p = (int32_t(a[i]) * int32_t(b[i]) + (1 << 14)) >> 15;
    d[i] = int16_t(std::min(p, 32767));
  }
}

uint16_t n02_min_u16(const uint16_t *a, int n) {
  uint16_t m = 0xFFFF;
  for (int i = 0; i < n; ++i)
    m = std::min(m, a[i]);
  return m;
}

int64_t n02_dot_i16(const int16_t *__restrict a, const int16_t *__restrict b,
                    int n) {
  int64_t s = 0;
  for (int i = 0; i < n; ++i)
    s += int32_t(a[i]) * int32_t(b[i]);
  return s;
}
