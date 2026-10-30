// Lambdas: value/reference/init captures, mutable, generic, and recursive lambdas.
#include <functional>

int apply_twice(int x) {
  auto f = [](int v) { return v * 3 + 1; };
  return f(f(x));
}

int capture_modes(int a, int &b) {
  auto by_val = [a]() { return a * 2; };
  auto by_ref = [&b]() { b += 10; return b; };
  auto init = [c = a + b, &b]() mutable { c += b; return c; };
  return by_val() + by_ref() + init() + init();
}

template <typename F> int invoke_n(F f, int n) {
  int s = 0;
  for (int i = 0; i < n; ++i) s += f(i);
  return s;
}

int generic_use(int n, double k) {
  auto gen = [k](auto x) { return static_cast<int>(x * k); };
  return invoke_n(gen, n) + gen(3.5f) + gen(7L);
}

int fact_recursive(int n) {
  auto fact = [](auto self, int m) -> int { return m <= 1 ? 1 : m * self(self, m - 1); };
  return fact(fact, n);
}

int fib_std_function(int n) {
  std::function<int(int)> fib = [&fib](int m) { return m < 2 ? m : fib(m - 1) + fib(m - 2); };
  return fib(n);
}

std::function<int(int)> make_adder(int base) {
  return [base](int x) { return x + base; };
}

int (*to_fnptr())(int) { return [](int x) { return x ^ 0x55; }; }

int counter_closure(int n) {
  auto counter = [count = 0]() mutable { return ++count; };
  int last = 0;
  for (int i = 0; i < n; ++i) last = counter();
  return last;
}
