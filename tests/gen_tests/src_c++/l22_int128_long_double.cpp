// __int128 / unsigned __int128 arithmetic and x87 long double (fp80) arithmetic.
typedef __int128 i128;
typedef unsigned __int128 u128;

u128 mul64x64(unsigned long a, unsigned long b) { return (u128)a * b; }
unsigned long mulhi(unsigned long a, unsigned long b) { return (unsigned long)(((u128)a * b) >> 64); }
i128 add128(i128 a, i128 b) { return a + b; }
i128 div128(i128 a, i128 b) { return a / b; }
u128 mod128(u128 a, u128 b) { return a % b; }
u128 shl128(u128 a, int s) { return a << s; }
i128 sar128(i128 a, int s) { return a >> s; }
bool lt128(i128 a, i128 b) { return a < b; }

u128 factorial128(unsigned n) {
  u128 r = 1;
  for (unsigned i = 2; i <= n; ++i) r *= i;
  return r;
}

u128 sum128(const u128 *v, int n) {
  u128 s = 0;
  for (int i = 0; i < n; ++i) s += v[i];
  return s;
}

long double ld_poly(long double x) { return ((3.0L * x + 2.0L) * x - 1.5L) * x + 0.25L; }
long double ld_div(long double a, long double b) { return a / b; }
long double ld_sum(const long double *v, int n) {
  long double s = 0;
  for (int i = 0; i < n; ++i) s += v[i];
  return s;
}
long double int_to_ld(i128 v) { return (long double)v; }
i128 ld_to_int(long double v) { return (i128)v; }
double ld_to_double(long double v) { return (double)v; }
bool ld_less(long double a, long double b) { return a < b; }
long double ld_abs(long double a) { return __builtin_fabsl(a); }
