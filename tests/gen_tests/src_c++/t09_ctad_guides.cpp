// Class template argument deduction and user-defined deduction guides.
#include <array>
#include <cstddef>
#include <type_traits>
#include <utility>
#include <vector>

template <typename T, std::size_t N>
struct Buffer {
  T data[N];
  constexpr std::size_t size() const { return N; }
  T sum() const { T s{}; for (std::size_t i = 0; i < N; ++i) s += data[i]; return s; }
};
template <typename T, typename... U>
Buffer(T, U...) -> Buffer<T, 1 + sizeof...(U)>;

template <typename A, typename B>
struct Pair {
  A first;
  B second;
  Pair(A a, B b) : first(a), second(b) {}
};
// String literals deduce to const char* rather than arrays.
template <std::size_t N, typename B>
Pair(const char (&)[N], B) -> Pair<const char *, B>;

template <typename T>
struct Span {
  T *ptr;
  std::size_t len;
  template <typename It>
  Span(It b, It e) : ptr(&*b), len(static_cast<std::size_t>(e - b)) {}
  T *begin() const { return ptr; }
  T *end() const { return ptr + len; }
};
template <typename It>
Span(It, It) -> Span<std::remove_reference_t<decltype(*std::declval<It>())>>;

template <typename F>
struct Scaler {
  F f;
  float k;
  float operator()(float x) const { return k * f(x); }
};
template <typename F> Scaler(F, float) -> Scaler<F>;

static_assert(std::is_same_v<decltype(Buffer{1, 2, 3}), Buffer<int, 3>>);
static_assert(std::is_same_v<decltype(Pair{"hi", 2.0}), Pair<const char *, double>>);

int t09_buffer_sum(int a, int b, int c, int d) {
  Buffer buf{a, b, c, d};
  return buf.sum() + static_cast<int>(buf.size());
}

double t09_span_sum(std::vector<double> &v) {
  Span s(v.begin(), v.end());
  double acc = 0;
  for (double x : s) acc += x;
  return acc;
}

void t09_scale(float *__restrict out, const float *__restrict in, std::size_t n, float k) {
  Scaler sc{[](float x) { return x * x + 1.0f; }, k};
  for (std::size_t i = 0; i < n; ++i) out[i] = sc(in[i]);
}

std::size_t t09_misc() {
  std::array arr{1.0, 2.0, 3.0};
  std::pair pr{arr.size(), 'c'};
  std::vector vec(5, 7L);
  Pair p{"name", 42};
  return pr.first + vec.size() + static_cast<std::size_t>(p.second) + (p.first[0] == 'n');
}
