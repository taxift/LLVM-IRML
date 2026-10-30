#include <functional>
#include <vector>

int fn_add(int a, int b) { return a + b; }

struct Accum {
  int total = 0;
  void add(int x) { total += x; }
};

int fn_apply_all(const std::vector<std::function<int(int)>> &fs, int x) {
  for (const auto &f : fs) x = f(x);
  return x;
}

int fn_pipeline(int x) {
  std::vector<std::function<int(int)>> fs;
  fs.push_back([](int v) { return v * 2; });
  fs.push_back(std::bind(fn_add, std::placeholders::_1, 10));
  fs.push_back([k = 3](int v) { return v - k; });
  return fn_apply_all(fs, x);
}

int fn_bind_member(int n) {
  Accum a;
  auto adder = std::bind(&Accum::add, &a, std::placeholders::_1);
  for (int i = 0; i < n; ++i) adder(i);
  return a.total;
}

int fn_invoke(int x) {
  Accum a;
  std::invoke(&Accum::add, a, x);
  return std::invoke(fn_add, a.total, x);
}

bool fn_empty_check(const std::function<void()> &f) { return static_cast<bool>(f); }

int fn_recursive(int n) {
  std::function<int(int)> fib = [&fib](int k) { return k < 2 ? k : fib(k - 1) + fib(k - 2); };
  return fib(n);
}

int fn_mem_fn(std::vector<Accum> &v, int x) {
  auto f = std::mem_fn(&Accum::add);
  for (auto &a : v) f(a, x);
  return v.empty() ? 0 : v.back().total;
}
