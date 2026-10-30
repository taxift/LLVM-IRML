#include <stddef.h>
#include <stdint.h>
#include <stdarg.h>
#include <setjmp.h>
#include <complex.h>
struct S { int a; double b; char c[3]; struct S *next; };
union U { int i; float f; long long l; };
typedef struct { unsigned x : 3, y : 5, z : 24; } BF;
static int counter;
_Thread_local int tls_var = 4;
__attribute__((weak)) int weak_var = 1;
const char *strs[] = {"a", "bc", "def", 0};
int arr2d[3][4] = {{1,2},{3}};
static void (*fptrs[2])(void);
int sum(int n, ...) { va_list ap; va_start(ap, n); int s = 0; for (int i = 0; i < n; i++) s += va_arg(ap, int); va_end(ap); return s; }
double vsumd(int n, va_list ap) { double s=0; while(n--) s += va_arg(ap,double); return s; }
int bf(BF *b) { b->y = 7; return b->x + b->z; }
long sw(int x) { switch (x) { case 1: return 10; case 2: case 3: return 20; case 100: return 5; default: return -1; } }
int cg(int i) { static void *tbl[] = { &&L1, &&L2 }; goto *tbl[i & 1]; L1: return 1; L2: return 2; }
int vla(int n) { int a[n]; for (int i=0;i<n;i++) a[i]=i*i; return a[n-1]; }
jmp_buf jb; int sj(void) { if (setjmp(jb)) return 1; longjmp(jb, 1); }
double complex cm(double complex a, double complex b) { return a * b / (a + b); }
__int128 i128(__int128 a, unsigned __int128 b) { return a * b + (a >> 3); }
_BitInt(37) bi(_BitInt(37) a) { return a * 3; }
float fl(float a, double b, long double c) { return a + b * c; }
_Float16 f16(_Float16 x) { return x * x; }
int atom(int *p) { __atomic_fetch_add(p, 1, __ATOMIC_SEQ_CST); int e = 0; __atomic_compare_exchange_n(p, &e, 5, 0, __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE); __atomic_thread_fence(__ATOMIC_RELEASE); return __atomic_load_n(p, __ATOMIC_RELAXED); }
int sync_ops(int *p) { return __sync_fetch_and_or(p, 3) + __sync_val_compare_and_swap(p, 1, 2); }
int asmf(int x) { int y; __asm__ volatile ("movl %1, %0" : "=r"(y) : "r"(x) : "memory"); return y; }
void *al(size_t n) { return __builtin_alloca(n); }
int bits(unsigned x) { return __builtin_popcount(x) + __builtin_clz(x|1) + __builtin_ctz(x|1) + __builtin_bswap32(x); }
int ovf(int a, int b) { int r; if (__builtin_add_overflow(a, b, &r)) return 0; return r; }
size_t objsz(char *p) { return __builtin_object_size(p, 0); }
void unr(void) { __builtin_unreachable(); }
int expect(int x) { if (__builtin_expect(x, 0)) return 1; return 2; }
void pf(int *p) { __builtin_prefetch(p); }
typedef float v4f __attribute__((vector_size(16)));
typedef int v8i __attribute__((ext_vector_type(8)));
v4f vadd(v4f a, v4f b) { return a + b * (v4f){1,2,3,4}; }
v8i vsh(v8i a) { return __builtin_shufflevector(a, a, 7,6,5,4,3,2,1,0); }
int vext(v8i a, int i) { return a[i]; }
struct S retS(struct S s) { s.a++; return s; }
void memops(char *d, const char *s, size_t n) { __builtin_memcpy(d, s, n); __builtin_memset(d, 0, 16); __builtin_memmove(d+1, d, 8); }
__attribute__((constructor(101))) static void ctor(void) { counter++; }
__attribute__((destructor)) static void dtor(void) { counter--; }
__attribute__((section(".mysec"), used)) int in_sec = 5;
__attribute__((visibility("hidden"))) int hid(void) { return 0; }
__attribute__((noinline, cold)) void coldf(void) {}
__attribute__((always_inline)) static inline int ai(int x) { return x+1; }
int use_ai(int x) { return ai(x); }
int aliased(void) { return 42; }
int alias_of(void) __attribute__((alias("aliased")));
static int impl1(void) { return 1; }
static void *resolver(void) { return impl1; }
int ifn(void) __attribute__((ifunc("resolver")));
__attribute__((aligned(64))) char big[100];
int nested_loops(int n) { int s = 0; for (int i=0;i<n;i++) for (int j=0;j<i;j++) { if ((i^j)&1) continue; s += i*j; if (s > 1000) break; } return s; }
float fmath(float x) { return __builtin_sqrtf(x) + __builtin_fabsf(x) + __builtin_floorf(x) + __builtin_fmaf(x,x,x); }
int cmpf(double a, double b) { return (a < b) + (a != b) * 2 + __builtin_isnan(a) * 4 + __builtin_isunordered(a, b); }
