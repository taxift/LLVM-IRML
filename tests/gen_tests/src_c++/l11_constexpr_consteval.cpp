// constexpr and consteval (C++20) functions, constinit, and if constexpr.
constexpr unsigned long long factorial(unsigned n) { return n <= 1 ? 1 : n * factorial(n - 1); }

consteval int popcount_ce(unsigned v) {
  int c = 0;
  while (v) { c += v & 1; v >>= 1; }
  return c;
}

constexpr int fib(int n) {
  int a = 0, b = 1;
  for (int i = 0; i < n; ++i) { int t = a + b; a = b; b = t; }
  return a;
}

struct Table {
  int v[16];
  constexpr Table() : v{} { for (int i = 0; i < 16; ++i) v[i] = fib(i) ^ (i * 7); }
};
constexpr Table table{};
constinit int global_seed = popcount_ce(0xF0F0F0F0u);

template <typename T> constexpr T absval(T x) {
  if constexpr (sizeof(T) >= 8) return x < 0 ? -x : x;
  else return x < 0 ? T(-x) : x;
}

static_assert(factorial(10) == 3628800ull);
static_assert(popcount_ce(255) == 8);

unsigned long long fact_runtime(unsigned n) { return factorial(n); }
unsigned long long fact_compile() { return factorial(20); }
int lookup(int i) { return table.v[i & 15]; }
int seed() { return global_seed + popcount_ce(0x12345678u); }
long abs_long(long x) { return absval(x); }
short abs_short(short x) { return absval(x); }
int fib_runtime(int n) { return fib(n); }
