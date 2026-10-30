// Strided and interleaved accesses with factors 2, 3, 4 and 8.
#include <cstdint>

void n09_deinterleave2(float *__restrict re, float *__restrict im,
                       const float *__restrict c, int n) {
  for (int i = 0; i < n; ++i) { re[i] = c[2 * i]; im[i] = c[2 * i + 1]; }
}

void n09_rgb_to_gray(uint8_t *__restrict g, const uint8_t *__restrict rgb,
                     int n) {
  for (int i = 0; i < n; ++i) {
    unsigned r = rgb[3 * i], gg = rgb[3 * i + 1], b = rgb[3 * i + 2];
    g[i] = uint8_t((77 * r + 150 * gg + 29 * b) >> 8);
  }
}

void n09_rgba_premul(uint8_t *__restrict p, int n) {
  for (int i = 0; i < n; ++i) {
    unsigned a = p[4 * i + 3];
    p[4 * i + 0] = uint8_t(p[4 * i + 0] * a / 255);
    p[4 * i + 1] = uint8_t(p[4 * i + 1] * a / 255);
    p[4 * i + 2] = uint8_t(p[4 * i + 2] * a / 255);
  }
}

int64_t n09_stride8_sum(const int64_t *a, int n) {
  int64_t s = 0;
  for (int i = 0; i < n; ++i) s += a[8 * i];
  return s;
}

void n09_complex_mul(float *__restrict d, const float *__restrict a,
                     const float *__restrict b, int n) {
  for (int i = 0; i < n; ++i) {
    float ar = a[2 * i], ai = a[2 * i + 1], br = b[2 * i], bi = b[2 * i + 1];
    d[2 * i] = ar * br - ai * bi;
    d[2 * i + 1] = ar * bi + ai * br;
  }
}

void n09_interleave4(int16_t *__restrict d, const int16_t *__restrict a,
                     const int16_t *__restrict b, const int16_t *__restrict c,
                     const int16_t *__restrict e, int n) {
  for (int i = 0; i < n; ++i) {
    d[4 * i] = a[i]; d[4 * i + 1] = b[i]; d[4 * i + 2] = c[i]; d[4 * i + 3] = e[i];
  }
}

void n09_runtime_stride(int32_t *__restrict d, const int32_t *__restrict s,
                        int stride, int n) {
  for (int i = 0; i < n; ++i) d[i] = s[i * stride];
}
