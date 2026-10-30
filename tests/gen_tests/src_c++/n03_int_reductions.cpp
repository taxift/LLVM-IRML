// Integer reductions: sum, product, and, or, xor, min, max over i32/i64.
#include <cstdint>
#include <algorithm>
#include <climits>

int32_t n03_sum_i32(const int32_t *a, int n) {
  int32_t s = 0;
  for (int i = 0; i < n; ++i) s += a[i];
  return s;
}

int64_t n03_prod_i64(const int64_t *a, int n) {
  int64_t p = 1;
  for (int i = 0; i < n; ++i) p *= a[i];
  return p;
}

uint32_t n03_and_u32(const uint32_t *a, int n) {
  uint32_t r = ~0u;
  for (int i = 0; i < n; ++i) r &= a[i];
  return r;
}

uint64_t n03_or_u64(const uint64_t *a, int n) {
  uint64_t r = 0;
  for (int i = 0; i < n; ++i) r |= a[i];
  return r;
}

uint16_t n03_xor_u16(const uint16_t *a, int n) {
  uint16_t r = 0;
  for (int i = 0; i < n; ++i) r ^= a[i];
  return r;
}

int64_t n03_min_i64(const int64_t *a, int n) {
  int64_t m = INT64_MAX;
  for (int i = 0; i < n; ++i) m = std::min(m, a[i]);
  return m;
}

int32_t n03_max_index_i32(const int32_t *a, int n) {
  // argmax: select-based reduction with index, often not vectorized
  int32_t best = INT_MIN, idx = -1;
  for (int i = 0; i < n; ++i)
    if (a[i] > best) { best = a[i]; idx = i; }
  return idx;
}

void n03_multi_reduce(const int32_t *a, int n, int32_t *out) {
  int32_t s = 0, mn = INT_MAX, mx = INT_MIN;
  for (int i = 0; i < n; ++i) {
    s += a[i];
    mn = std::min(mn, a[i]);
    mx = std::max(mx, a[i]);
  }
  out[0] = s; out[1] = mn; out[2] = mx;
}
