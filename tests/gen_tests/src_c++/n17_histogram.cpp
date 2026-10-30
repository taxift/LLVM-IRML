// Histograms: scatter with potential index conflicts (not vectorizable safely).
#include <cstdint>

void n17_hist_u8(uint32_t (&h)[256], const uint8_t *s, int n) {
  for (int i = 0; i < n; ++i) h[s[i]]++;
}

void n17_hist_weighted(float *__restrict h, const int32_t *__restrict bin,
                       const float *__restrict w, int n) {
  for (int i = 0; i < n; ++i) h[bin[i]] += w[i];
}

void n17_hist_binned(int32_t *__restrict h, const float *__restrict x,
                     float lo, float inv_w, int nb, int n) {
  for (int i = 0; i < n; ++i) {
    int b = int((x[i] - lo) * inv_w);
    if (b >= 0 && b < nb) h[b]++;
  }
}

void n17_hist_privatized(uint32_t (&h)[16], const uint8_t *__restrict s,
                         int n) {
  // nibble histogram via per-bin counting: each bin loop vectorizes
  for (int b = 0; b < 16; ++b) {
    uint32_t c = 0;
    for (int i = 0; i < n; ++i) c += (s[i] & 15) == b;
    h[b] += c;
  }
}

void n17_scatter_max(int32_t *__restrict m, const int32_t *__restrict key,
                     const int32_t *__restrict v, int n) {
  for (int i = 0; i < n; ++i)
    if (v[i] > m[key[i]]) m[key[i]] = v[i];
}
