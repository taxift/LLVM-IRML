void maybe_alias(int *a, int *b, int n) { for (int i = 0; i < n; ++i) a[i] = b[i] + 1; }
void rev(float *__restrict o, const float *a, int n) { for (int i = 0; i < n; ++i) o[i] = a[n - 1 - i]; }
int early_exit(const int *a, int n) { for (int i = 0; i < n; ++i) if (a[i] == 42) return i; return -1; }
void prefix(int *a, int n) { for (int i = 1; i < n; ++i) a[i] += a[i - 1]; }
void unaligned_tail(char *__restrict o, const char *a, int n) { for (int i = 0; i < n; ++i) o[i] = a[i] | 0x20; }
