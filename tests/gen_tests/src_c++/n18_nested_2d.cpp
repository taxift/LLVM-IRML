// Nested loops over 2D arrays: matmul, transpose, stencil, row reductions.
#include <cstdint>

constexpr int N18 = 64;

void n18_matmul(float (&__restrict c)[N18][N18], const float (&a)[N18][N18],
                const float (&b)[N18][N18]) {
  for (int i = 0; i < N18; ++i)
    for (int k = 0; k < N18; ++k) {
      float aik = a[i][k];
      for (int j = 0; j < N18; ++j) c[i][j] += aik * b[k][j];
    }
}

void n18_transpose(int32_t (&__restrict d)[N18][N18],
                   const int32_t (&s)[N18][N18]) {
  for (int i = 0; i < N18; ++i)
    for (int j = 0; j < N18; ++j) d[j][i] = s[i][j];
}

void n18_stencil5(double *__restrict out, const double *__restrict in, int rows,
                  int cols) {
  for (int i = 1; i < rows - 1; ++i)
    for (int j = 1; j < cols - 1; ++j)
      out[i * cols + j] = 0.2 * (in[i * cols + j] + in[(i - 1) * cols + j] +
                                 in[(i + 1) * cols + j] + in[i * cols + j - 1] +
                                 in[i * cols + j + 1]);
}

void n18_row_sums(int64_t *__restrict r, const int16_t *__restrict m, int rows,
                  int cols) {
  for (int i = 0; i < rows; ++i) {
    int64_t s = 0;
    for (int j = 0; j < cols; ++j) s += m[i * cols + j];
    r[i] = s;
  }
}

void n18_col_sums(int32_t *__restrict c, const int32_t *__restrict m, int rows,
                  int cols) {
  for (int j = 0; j < cols; ++j) c[j] = 0;
  for (int i = 0; i < rows; ++i)
    for (int j = 0; j < cols; ++j) c[j] += m[i * cols + j];
}

void n18_triangular(float (&a)[N18][N18], float k) {
  // inner trip count depends on outer index
  for (int i = 0; i < N18; ++i)
    for (int j = 0; j <= i; ++j) a[i][j] *= k;
}
