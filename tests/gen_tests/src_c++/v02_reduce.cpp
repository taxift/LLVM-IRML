#include <cstdint>
#include <cstddef>
int sum_i32(const int *a, std::size_t n) { int s = 0; for (std::size_t i = 0; i < n; ++i) s += a[i]; return s; }
std::int64_t sum_wide(const std::int16_t *a, int n) { std::int64_t s = 0; for (int i = 0; i < n; ++i) s += a[i]; return s; }
unsigned max_u32(const unsigned *a, int n) { unsigned m = 0; for (int i = 0; i < n; ++i) m = a[i] > m ? a[i] : m; return m; }
float sum_f(const float *a, int n) { float s = 0; for (int i = 0; i < n; ++i) s += a[i]; return s; }
int count_if_pos(const int *a, int n) { int c = 0; for (int i = 0; i < n; ++i) c += a[i] > 0; return c; }
