// Reversed loops: descending induction variables and reversed accesses.
#include <cstdint>
#include <cstddef>

void n10_reverse_copy(int32_t *__restrict d, const int32_t *__restrict s,
                      int n) {
  for (int i = 0; i < n; ++i) d[i] = s[n - 1 - i];
}

void n10_down_count(float *__restrict d, const float *__restrict s, float k,
                    int n) {
  for (int i = n - 1; i >= 0; --i) d[i] = s[i] * k;
}

int64_t n10_reverse_sum(const int16_t *a, size_t n) {
  int64_t s = 0;
  for (size_t i = n; i-- > 0;) s += a[i];
  return s;
}

void n10_reverse_inplace_shift(int32_t *a, int n) {
  // backward loop that reads a[i-1] after writing a[i]: safe when reversed
  for (int i = n - 1; i > 0; --i) a[i] = a[i - 1] + 1;
}

void n10_reverse_u8_xor(uint8_t *__restrict d, const uint8_t *__restrict s,
                        uint8_t k, unsigned n) {
  for (unsigned i = n; i != 0; --i) d[i - 1] = s[n - i] ^ k;
}

double n10_horner_rev(const double *c, double x, int n) {
  // reverse Horner evaluation: serial dependency
  double r = 0.0;
  for (int i = n - 1; i >= 0; --i) r = r * x + c[i];
  return r;
}
