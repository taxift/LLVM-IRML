// Bit manipulation: popcount, clz/ctz, rotates, bswap via compiler builtins.
#include <cstdint>

void n13_popcount_u32(uint8_t *__restrict d, const uint32_t *__restrict s,
                      int n) {
  for (int i = 0; i < n; ++i) d[i] = uint8_t(__builtin_popcount(s[i]));
}

uint64_t n13_popcount_total(const uint64_t *s, int n) {
  uint64_t t = 0;
  for (int i = 0; i < n; ++i) t += __builtin_popcountll(s[i]);
  return t;
}

void n13_clz_u32(int32_t *__restrict d, const uint32_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = s[i] ? __builtin_clz(s[i]) : 32;
}

void n13_ctz_u64(int64_t *__restrict d, const uint64_t *__restrict s, int n) {
  for (int i = 0; i < n; ++i) d[i] = s[i] ? __builtin_ctzll(s[i]) : 64;
}

void n13_rotl_u32(uint32_t *__restrict d, const uint32_t *__restrict s,
                  const uint32_t *__restrict r, int n) {
  for (int i = 0; i < n; ++i) {
    uint32_t k = r[i] & 31;
    d[i] = (s[i] << k) | (s[i] >> ((32 - k) & 31));
  }
}

void n13_rotr_u64_builtin(uint64_t *__restrict d, const uint64_t *__restrict s,
                          int n) {
  for (int i = 0; i < n; ++i) d[i] = __builtin_rotateright64(s[i], 13);
}

void n13_bswap_u32(uint32_t *__restrict d, const uint32_t *__restrict s,
                   int n) {
  for (int i = 0; i < n; ++i) d[i] = __builtin_bswap32(s[i]);
}

void n13_bswap_u16(uint16_t *a, int n) {
  for (int i = 0; i < n; ++i) a[i] = __builtin_bswap16(a[i]);
}

void n13_bitreverse_u8(uint8_t *a, int n) {
  for (int i = 0; i < n; ++i) a[i] = __builtin_bitreverse8(a[i]);
}

void n13_andnot_blend(uint64_t *__restrict d, const uint64_t *__restrict a,
                      const uint64_t *__restrict b,
                      const uint64_t *__restrict m, int n) {
  for (int i = 0; i < n; ++i) d[i] = (a[i] & m[i]) | (b[i] & ~m[i]);
}
