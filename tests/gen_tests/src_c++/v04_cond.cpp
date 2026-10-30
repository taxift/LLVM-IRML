void cond_store(int *__restrict a, const int *__restrict b, int n) {
  for (int i = 0; i < n; ++i) if (b[i] > 0) a[i] = b[i] * 2;
}
void select_min(float *__restrict o, const float *a, const float *b, int n) {
  for (int i = 0; i < n; ++i) o[i] = a[i] < b[i] ? a[i] : b[i];
}
void gather(float *__restrict o, const float *t, const int *idx, int n) {
  for (int i = 0; i < n; ++i) o[i] = t[idx[i]];
}
void scatter(float *t, const float *v, const int *idx, int n) {
  for (int i = 0; i < n; ++i) t[idx[i]] = v[i];
}
