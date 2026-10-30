// Conditional (masked) loads and stores, if-conversion.
#include <cstdint>

void n08_masked_store(int32_t *__restrict d, const int32_t *__restrict a,
                      int n) {
  for (int i = 0; i < n; ++i)
    if (a[i] > 0) d[i] = a[i] * 2;
}

void n08_masked_load(float *__restrict d, const float *__restrict a,
                     const float *__restrict b, const uint8_t *__restrict m,
                     int n) {
  for (int i = 0; i < n; ++i)
    d[i] = m[i] ? a[i] + b[i] : 0.0f;
}

int64_t n08_cond_sum(const int64_t *__restrict a, const int32_t *__restrict c,
                     int n) {
  int64_t s = 0;
  for (int i = 0; i < n; ++i)
    if (c[i] & 1) s += a[i];
  return s;
}

void n08_cond_div(int32_t *__restrict d, const int32_t *__restrict a,
                  const int32_t *__restrict b, int n) {
  // division guarded by a condition: must not trap on masked lanes
  for (int i = 0; i < n; ++i)
    if (b[i] != 0) d[i] = a[i] / b[i];
}

void n08_select_chain(int16_t *__restrict d, const int16_t *__restrict a,
                      int16_t lo, int16_t hi, int n) {
  for (int i = 0; i < n; ++i) {
    int16_t v = a[i];
    if (v < lo) v = lo;
    else if (v > hi) v = hi;
    d[i] = v;
  }
}

int n08_count_if(const double *a, double t, int n) {
  int c = 0;
  for (int i = 0; i < n; ++i) c += a[i] > t;
  return c;
}
