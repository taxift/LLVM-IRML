// Variable-amount shifts and division/modulo by constants.
#include <cstdint>

void n14_shl_var_u32(uint32_t *__restrict d, const uint32_t *__restrict a,
                     const uint32_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = a[i] << (s[i] & 31);
}

void n14_ashr_var_i16(int16_t *__restrict d, const int16_t *__restrict a,
                      const int16_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = int16_t(a[i] >> (s[i] & 15));
}

void n14_lshr_var_u64(uint64_t *__restrict d, const uint64_t *__restrict a,
                      const uint8_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = a[i] >> (s[i] & 63);
}

void n14_shift_uniform(int32_t *a, int sh, int n) {
  for (int i = 0; i < n; ++i) a[i] = a[i] >> sh;
}

void n14_div7_i32(int32_t *__restrict d, const int32_t *__restrict a, int n) {
  for (int i = 0; i < n; ++i) d[i] = a[i] / 7;
}

void n14_mod10_u32(uint32_t *__restrict d, const uint32_t *__restrict a,
                   int n) {
  for (int i = 0; i < n; ++i) d[i] = a[i] % 10u;
}

void n14_div_pow2_signed(int64_t *__restrict d, const int64_t *__restrict a,
                         int n) {
  for (int i = 0; i < n; ++i) d[i] = a[i] / 16;
}

void n14_divmod_u16(uint16_t *__restrict q, uint16_t *__restrict r,
                    const uint16_t *__restrict a, int n) {
  for (int i = 0; i < n; ++i) { q[i] = a[i] / 100; r[i] = a[i] % 100; }
}

void n14_div_by_var(int32_t *__restrict d, const int32_t *__restrict a, int k,
                    int n) {
  // loop-invariant divisor: no constant magic, vectorized idiv is costly
  for (int i = 0; i < n; ++i) d[i] = a[i] / k;
}

void n14_mod_neg3_i8(int8_t *__restrict d, const int8_t *__restrict a, int n) {
  for (int i = 0; i < n; ++i) d[i] = int8_t(a[i] % -3);
}
