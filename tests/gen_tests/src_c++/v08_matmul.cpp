constexpr int N = 64;
void matmul(float (&c)[N][N], const float (&a)[N][N], const float (&b)[N][N]) {
  for (int i = 0; i < N; ++i)
    for (int k = 0; k < N; ++k)
      for (int j = 0; j < N; ++j) c[i][j] += a[i][k] * b[k][j];
}
void transpose(double *__restrict o, const double *a, int n) {
  for (int i = 0; i < n; ++i) for (int j = 0; j < n; ++j) o[j * n + i] = a[i * n + j];
}
float stencil(float *__restrict o, const float *a, int n) {
  float s = 0;
  for (int i = 1; i + 1 < n; ++i) { o[i] = 0.25f * a[i - 1] + 0.5f * a[i] + 0.25f * a[i + 1]; s += o[i]; }
  return s;
}
