// Widening and narrowing integer conversions across element sizes.
#include <cstdint>

void n12_u8_to_u32(uint32_t *__restrict d, const uint8_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = s[i];
}

void n12_i16_to_i64(int64_t *__restrict d, const int16_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = int64_t(s[i]) << 3;
}

void n12_i32_to_i8_trunc(int8_t *__restrict d, const int32_t *__restrict s,
                         int n) {
  for (int i = 0; i < n; ++i) d[i] = int8_t(s[i]);
}

void n12_u32_to_u16_sat(uint16_t *__restrict d, const uint32_t *__restrict s,
                        int n) {
  for (int i = 0; i < n; ++i) d[i] = s[i] > 0xFFFFu ? 0xFFFFu : uint16_t(s[i]);
}

void n12_i64_to_i32_shift(int32_t *__restrict d, const int64_t *__restrict s,
                          int n) {
  for (int i = 0; i < n; ++i) d[i] = int32_t(s[i] >> 32);
}

void n12_pack_i16_to_u8(uint8_t *__restrict d, const int16_t *__restrict s,
                        int n) {
  for (int i = 0; i < n; ++i) {
    int16_t v = s[i];
    d[i] = v < 0 ? 0 : (v > 255 ? 255 : uint8_t(v));
  }
}

void n12_widen_mul_u16(uint32_t *__restrict d, const uint16_t *__restrict a,
                       const uint16_t *__restrict b, int n) {
  for (int i = 0; i < n; ++i) d[i] = uint32_t(a[i]) * b[i];
}

void n12_sext_zext_mix(int32_t *__restrict d, const int8_t *__restrict a,
                       const uint8_t *__restrict b, int n) {
  for (int i = 0; i < n; ++i) d[i] = int32_t(a[i]) - int32_t(b[i]);
}
