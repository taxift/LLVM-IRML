// Loops with early exits (search loops) and unknown trip counts.
#include <cstdint>
#include <cstddef>

int n16_find_first_i32(const int32_t *a, int32_t key, int n) {
  for (int i = 0; i < n; ++i)
    if (a[i] == key) return i;
  return -1;
}

size_t n16_strlen_like(const char *s) {
  size_t i = 0;
  while (s[i]) ++i;
  return i;
}

bool n16_all_positive(const double *a, int n) {
  for (int i = 0; i < n; ++i)
    if (!(a[i] > 0.0)) return false;
  return true;
}

int n16_first_mismatch(const uint8_t *a, const uint8_t *b, int n) {
  for (int i = 0; i < n; ++i)
    if (a[i] != b[i]) return i;
  return n;
}

int64_t n16_sum_until_neg(const int64_t *a, int n) {
  int64_t s = 0;
  for (int i = 0; i < n; ++i) {
    if (a[i] < 0) break;
    s += a[i];
  }
  return s;
}

bool n16_any_set_fixed(const uint32_t (&a)[64]) {
  // fixed trip count, no early exit: or-reduction instead
  uint32_t r = 0;
  for (int i = 0; i < 64; ++i) r |= a[i];
  return r != 0;
}

void n16_while_unknown(int16_t *__restrict d, const int16_t *__restrict s,
                       const int16_t *end) {
  // pointer-bounded loop: trip count computed from pointer difference
  while (s != end) *d++ = int16_t(*s++ * 3);
}
