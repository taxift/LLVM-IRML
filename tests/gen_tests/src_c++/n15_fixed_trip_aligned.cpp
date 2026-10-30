// Fixed-size arrays with known trip counts and __attribute__((aligned)) data.
#include <cstdint>

#define N15 1024

alignas(64) int32_t n15_a[N15];
alignas(64) int32_t n15_b[N15];
int32_t n15_c[N15] __attribute__((aligned(64)));
float n15_f[N15] __attribute__((aligned(32)));
int16_t n15_odd[37] __attribute__((aligned(16)));

void n15_add_global() {
  for (int i = 0; i < N15; ++i) n15_c[i] = n15_a[i] + n15_b[i];
}

int64_t n15_sum_global() {
  int64_t s = 0;
  for (int i = 0; i < N15; ++i) s += n15_c[i];
  return s;
}

void n15_scale_f(float k) {
  for (int i = 0; i < N15; ++i) n15_f[i] *= k;
}

void n15_odd_trip(int16_t k) {
  // 37 iterations: vector body plus scalar epilogue
  for (int i = 0; i < 37; ++i) n15_odd[i] = int16_t(n15_odd[i] * k + 1);
}

struct alignas(32) N15Vec8 { float v[8]; };

N15Vec8 n15_vec8_add(const N15Vec8 &a, const N15Vec8 &b) {
  N15Vec8 r;
  for (int i = 0; i < 8; ++i) r.v[i] = a.v[i] + b.v[i];
  return r;
}

void n15_local_array(uint8_t *out) {
  alignas(32) uint8_t tmp[64];
  for (int i = 0; i < 64; ++i) tmp[i] = uint8_t(i * 3);
  for (int i = 0; i < 64; ++i) out[i] = tmp[63 - i] ^ tmp[i];
}

void n15_assume_aligned(double *p, int n) {
  double *q = static_cast<double *>(__builtin_assume_aligned(p, 64));
  for (int i = 0; i < n; ++i) q[i] = q[i] * 2.0 + 1.0;
}
