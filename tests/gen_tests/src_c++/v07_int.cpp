#include <cstdint>
#include <cstdlib>
void conv8to32(std::int32_t *__restrict o, const std::int8_t *a, int n) { for (int i = 0; i < n; ++i) o[i] = a[i]; }
void trunc32to8(std::uint8_t *__restrict o, const std::uint32_t *a, int n) { for (int i = 0; i < n; ++i) o[i] = a[i]; }
void absdiff(int *__restrict o, const int *a, const int *b, int n) { for (int i = 0; i < n; ++i) o[i] = std::abs(a[i] - b[i]); }
void shifts(unsigned *__restrict o, const unsigned *a, int s, int n) { for (int i = 0; i < n; ++i) o[i] = (a[i] << s) ^ (a[i] >> 3); }
void satadd(std::uint8_t *__restrict o, const std::uint8_t *a, const std::uint8_t *b, int n) {
  for (int i = 0; i < n; ++i) { unsigned s = a[i] + b[i]; o[i] = s > 255 ? 255 : s; }
}
void i2f(float *__restrict o, const int *a, int n) { for (int i = 0; i < n; ++i) o[i] = (float)a[i] * 0.5f; }
