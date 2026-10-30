struct P { float x, y, z; };
void norm2(float *__restrict o, const P *p, int n) {
  for (int i = 0; i < n; ++i) o[i] = p[i].x * p[i].x + p[i].y * p[i].y + p[i].z * p[i].z;
}
void deinterleave(int *__restrict re, int *__restrict im, const int *c, int n) {
  for (int i = 0; i < n; ++i) { re[i] = c[2 * i]; im[i] = c[2 * i + 1]; }
}
void stride4(double *__restrict o, const double *a, int n) {
  for (int i = 0; i < n; ++i) o[i] = a[4 * i] + a[4 * i + 3];
}
