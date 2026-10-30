// Loop pragmas (vectorize, width, interleave) and aliasing via __restrict.
#include <cstdint>

void n20_maybe_alias(int32_t *d, const int32_t *s, int n) {
  // no restrict: runtime alias checks needed
  for (int i = 0; i < n; ++i) d[i] = s[i] + 1;
}

void n20_restrict(int32_t *__restrict d, const int32_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = s[i] + 1;
}

void n20_width16(uint8_t *__restrict d, const uint8_t *__restrict s, int n) {
#pragma clang loop vectorize_width(16)
  for (int i = 0; i < n; ++i) d[i] = uint8_t(s[i] * 5 + 3);
}

void n20_width16_i64(int64_t *__restrict d, const int64_t *__restrict s,
                     int n) {
  // VF 16 of i64 exceeds a 256-bit register: multiple parts per vector op
#pragma clang loop vectorize_width(16)
  for (int i = 0; i < n; ++i) d[i] = s[i] * 3 - 1;
}

void n20_interleave4(float *__restrict d, const float *__restrict s, float k,
                     int n) {
#pragma clang loop vectorize(enable) interleave_count(4)
  for (int i = 0; i < n; ++i) d[i] = s[i] * k;
}

void n20_disable(int16_t *__restrict d, const int16_t *__restrict s, int n) {
#pragma clang loop vectorize(disable)
  for (int i = 0; i < n; ++i) d[i] = int16_t(s[i] - 2);
}

void n20_scalable_fixed(uint16_t *__restrict d, const uint16_t *__restrict s,
                        int n) {
#pragma clang loop vectorize_width(8, fixed) interleave_count(2)
  for (int i = 0; i < n; ++i) d[i] = uint16_t(s[i] | 0x8000u);
}

void n20_predicate(int32_t *__restrict d, const int32_t *__restrict s, int n) {
#pragma clang loop vectorize(enable) vectorize_predicate(enable)
  for (int i = 0; i < n; ++i) d[i] = s[i] ^ 0x55;
}

void n20_distribute(int32_t *__restrict a, int32_t *__restrict b,
                    const int32_t *__restrict c, int n) {
#pragma clang loop distribute(enable)
  for (int i = 1; i < n; ++i) {
    a[i] = c[i] * 2;
    b[i] = b[i - 1] + c[i];
  }
}
