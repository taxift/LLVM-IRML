/* freestanding: no libc headers, for cross targets */
typedef unsigned long size_t;
struct P { int x; short y; char z; long long w; float f; double d; };
struct Small { char a, b; };
struct Big { long a[8]; };
static int g[16];
int tl;
int va_sum(int n, ...) { __builtin_va_list ap; __builtin_va_start(ap, n); int s = 0; while (n--) s += __builtin_va_arg(ap, int); __builtin_va_end(ap); return s; }
struct P passP(struct P p, struct Small s, struct Big b) { p.x += s.a + b.a[7]; return p; }
struct Small retSmall(void) { struct Small s = {1, 2}; return s; }
double fp(float a, double b, long double c) { return a / b + (double)c; }
long long ll(long long a, unsigned long long b) { return a / (long long)b + (a % 7); }
int atom(int *p) { return __atomic_fetch_add(p, 1, __ATOMIC_SEQ_CST) + __atomic_exchange_n(p, 3, __ATOMIC_ACQUIRE); }
_Bool cas(long *p, long e, long d) { return __atomic_compare_exchange_n(p, &e, d, 1, __ATOMIC_SEQ_CST, __ATOMIC_RELAXED); }
int sw(int x) { switch (x) { case 0: return g[0]; case 5: return g[5]; case 9: return g[9]; case 13: return 1; default: return tl; } }
void cpy(char *d, const char *s, size_t n) { while (n--) *d++ = *s++; }
int loop(int *a, int n) { int s = 0; for (int i = 0; i < n; i++) s += a[i] * a[i]; return s; }
float vec(float *a, float *b, int n) { float s = 0; for (int i = 0; i < n; i++) s += a[i] * b[i]; return s; }
typedef int v4i __attribute__((vector_size(16)));
v4i vadd(v4i a, v4i b) { return a + b; }
int bits(unsigned x) { return __builtin_popcount(x) + __builtin_clz(x | 1); }
void *fpt[] = { (void*)passP, (void*)retSmall, (void*)&g[3] };
const char msg[] = "hello\n\t\"\\";
int indirect(int (*f)(int), int x) { return f(x) + f(x+1); }
int cg(int i) { static void *t[] = {&&a, &&b}; goto *t[i&1]; a: return 1; b: return 2; }
__attribute__((noreturn)) void die(void) { __builtin_trap(); }
