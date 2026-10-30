// Loop-carried dependences that block vectorization: prefix sums, recurrences.
#include <cstdint>

void n06_prefix_sum_i32(int32_t *a, int n) {
  for (int i = 1; i < n; ++i) a[i] += a[i - 1];
}

void n06_prefix_sum_out(int64_t *__restrict out, const int32_t *__restrict in,
                        int n) {
  int64_t acc = 0;
  for (int i = 0; i < n; ++i) { acc += in[i]; out[i] = acc; }
}

void n06_iir_filter(float *__restrict y, const float *__restrict x, float a,
                    int n) {
  float prev = 0.0f;
  for (int i = 0; i < n; ++i) { prev = a * prev + x[i]; y[i] = prev; }
}

void n06_dist2_dep(int32_t *a, int n) {
  // distance-2 dependence: max safe VF is 2
  for (int i = 2; i < n; ++i) a[i] = a[i - 2] * 3 + 1;
}

void n06_forward_dep_ok(int32_t *a, int n) {
  // reads ahead of the write: no true dependence
  for (int i = 0; i < n - 1; ++i) a[i] = a[i + 1] + 7;
}

uint32_t n06_lcg(uint32_t *out, uint32_t seed, int n) {
  for (int i = 0; i < n; ++i) { seed = seed * 1664525u + 1013904223u; out[i] = seed; }
  return seed;
}

void n06_first_order_rec(int32_t *__restrict b, const int32_t *__restrict a,
                         int n) {
  // first-order recurrence on a load: vectorizable via splice
  int32_t prev = 0;
  for (int i = 0; i < n; ++i) { b[i] = a[i] - prev; prev = a[i]; }
}
