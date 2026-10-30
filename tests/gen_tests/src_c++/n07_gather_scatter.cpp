// Indexed (gather/scatter) accesses through index arrays of various widths.
#include <cstdint>

void n07_gather_f32(float *__restrict d, const float *__restrict src,
                    const int32_t *__restrict idx, int n) {
  for (int i = 0; i < n; ++i) d[i] = src[idx[i]];
}

void n07_gather_i64_u16idx(int64_t *__restrict d, const int64_t *__restrict src,
                           const uint16_t *__restrict idx, int n) {
  for (int i = 0; i < n; ++i) d[i] = src[idx[i]] * 2;
}

void n07_scatter_f64(double *__restrict d, const double *__restrict src,
                     const int32_t *__restrict idx, int n) {
  for (int i = 0; i < n; ++i) d[idx[i]] = src[i];
}

void n07_gather_scatter(int32_t *__restrict d, const int32_t *__restrict s,
                        const int32_t *__restrict gi,
                        const int32_t *__restrict si, int n) {
  for (int i = 0; i < n; ++i) d[si[i]] = s[gi[i]] + 1;
}

float n07_sparse_dot(const float *__restrict vals, const int32_t *__restrict cols,
                     const float *__restrict x, int nnz) {
#pragma clang fp reassociate(on)
  float s = 0.0f;
  for (int i = 0; i < nnz; ++i) s += vals[i] * x[cols[i]];
  return s;
}

void n07_lut_u8(uint8_t *__restrict d, const uint8_t *__restrict s,
                const uint8_t (&lut)[256], int n) {
  for (int i = 0; i < n; ++i) d[i] = lut[s[i]];
}
