// i8/u8 element-wise ops, saturating add/sub, and widening sums.
#include <cstdint>
#include <algorithm>
#include <cstdlib>

void n01_add_sat_u8(uint8_t *__restrict d, const uint8_t *__restrict a,
                    const uint8_t *__restrict b, int n) {
  for (int i = 0; i < n; ++i) {
    unsigned s = unsigned(a[i]) + unsigned(b[i]);
    d[i] = s > 255u ? 255u : uint8_t(s);
  }
}

void n01_sub_sat_i8(int8_t *__restrict d, const int8_t *__restrict a,
                    const int8_t *__restrict b, int n) {
  for (int i = 0; i < n; ++i) {
    int s = int(a[i]) - int(b[i]);
    d[i] = int8_t(std::clamp(s, -128, 127));
  }
}

int32_t n01_sum_widen_i8(const int8_t *a, int n) {
  int32_t s = 0;
  for (int i = 0; i < n; ++i)
    s += a[i];
  return s;
}

uint32_t n01_sad_u8(const uint8_t *__restrict a, const uint8_t *__restrict b,
                    int n) {
  uint32_t s = 0;
  for (int i = 0; i < n; ++i)
    s += uint32_t(std::abs(int(a[i]) - int(b[i])));
  return s;
}

void n01_avg_u8(uint8_t *__restrict d, const uint8_t *__restrict a,
                const uint8_t *__restrict b, int n) {
  for (int i = 0; i < n; ++i)
    d[i] = uint8_t((unsigned(a[i]) + unsigned(b[i]) + 1u) >> 1);
}

int8_t n01_max_i8(const int8_t *a, int n) {
  int8_t m = -128;
  for (int i = 0; i < n; ++i)
    m = std::max(m, a[i]);
  return m;
}
