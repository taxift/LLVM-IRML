// Variadic templates, parameter packs, and fold expressions.
#include <cstddef>

template <typename... Ts> auto sum(Ts... xs) { return (xs + ... + 0); }
template <typename... Ts> bool all_positive(Ts... xs) { return ((xs > 0) && ...); }
template <typename... Ts> bool any_zero(Ts... xs) { return ((xs == 0) || ...); }
template <typename... Ts> constexpr std::size_t count() { return sizeof...(Ts); }

template <typename F, typename... Args> void for_each_arg(F f, Args... args) { (f(args), ...); }

template <typename T> T maxv(T a) { return a; }
template <typename T, typename... Rest> T maxv(T a, Rest... rest) {
  T m = maxv(rest...);
  return a > m ? a : m;
}

template <typename... Ts> struct Tuple;
template <> struct Tuple<> { static constexpr int depth = 0; };
template <typename H, typename... T> struct Tuple<H, T...> : Tuple<T...> {
  H head;
  static constexpr int depth = 1 + Tuple<T...>::depth;
};

template <int... Is> int sum_indices() { return (Is * ... * 1) + (Is + ...); }

long sum_mixed(int a, long b, short c, char d) { return sum(a, b, c, d); }
double sum_doubles(double a, double b, double c) { return sum(a, b, c); }
bool check_pos(int a, int b, int c, int d) { return all_positive(a, b, c, d); }
bool check_zero(long a, long b, long c) { return any_zero(a, b, c); }
int max5(int a, int b, int c, int d, int e) { return maxv(a, b, c, d, e); }
int indices() { return sum_indices<1, 2, 3, 4>() + Tuple<int, char, double>::depth + (int)count<int, int, int>(); }

void accumulate(int *out, int a, int b, int c) {
  for_each_arg([out](int v) { *out += v * v; }, a, b, c);
}
