// C++20 concepts constraining generic algorithms, plus template lambdas.
#include <concepts>
#include <cstddef>
#include <cstdint>
#include <type_traits>

template <typename T>
concept Arithmetic = std::integral<T> || std::floating_point<T>;

template <typename C>
concept ContiguousRange = requires(C c) {
  { c.data() } -> std::convertible_to<const typename C::value_type *>;
  { c.size() } -> std::convertible_to<std::size_t>;
};

template <typename F, typename T>
concept UnaryOp = std::regular_invocable<F, T> && std::convertible_to<std::invoke_result_t<F, T>, T>;

template <Arithmetic T, UnaryOp<T> F>
void map_inplace(T *p, std::size_t n, F f) {
  for (std::size_t i = 0; i < n; ++i) p[i] = f(p[i]);
}

template <Arithmetic T>
  requires(sizeof(T) >= 4)
T sum(const T *p, std::size_t n) {
  T s{};
  for (std::size_t i = 0; i < n; ++i) s += p[i];
  return s;
}

template <std::integral T>
T sum(const T *p, std::size_t n) requires(sizeof(T) < 4) {
  std::int32_t s = 0;
  for (std::size_t i = 0; i < n; ++i) s += p[i];
  return static_cast<T>(s);
}

template <ContiguousRange R>
auto range_max(const R &r) {
  auto *d = r.data();
  auto m = d[0];
  for (std::size_t i = 1; i < r.size(); ++i) m = d[i] > m ? d[i] : m;
  return m;
}

template <typename T, std::size_t N>
struct Arr {
  using value_type = T;
  T v[N];
  const T *data() const { return v; }
  constexpr std::size_t size() const { return N; }
};

template std::int32_t sum<std::int32_t>(const std::int32_t *, std::size_t);
template double sum<double>(const double *, std::size_t);
template std::int16_t sum<std::int16_t>(const std::int16_t *, std::size_t);

void t12_clamp_floats(float *p, std::size_t n, float lo, float hi) {
  auto clamp = []<std::floating_point T>(T x, T a, T b) { return x < a ? a : (x > b ? b : x); };
  map_inplace(p, n, [&](float x) { return clamp(x, lo, hi); });
}

void t12_square_ints(std::int32_t *p, std::size_t n) {
  auto sq = []<std::integral T>(T x) -> T { return x * x; };
  map_inplace(p, n, sq);
}

int t12_arr_max(const Arr<int, 32> &a) { return range_max(a); }
double t12_arr_maxd(const Arr<double, 12> &a) { return range_max(a); }
