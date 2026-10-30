// Variadic templates: a tiny tuple and a type-safe printf-like formatter.
#include <cstddef>
#include <cstdio>
#include <type_traits>
#include <utility>

template <std::size_t I, typename T>
struct TupleLeaf { T value; };

template <typename Seq, typename... Ts> struct TupleImpl;
template <std::size_t... Is, typename... Ts>
struct TupleImpl<std::index_sequence<Is...>, Ts...> : TupleLeaf<Is, Ts>... {
  constexpr TupleImpl(Ts... vs) : TupleLeaf<Is, Ts>{vs}... {}
};

template <typename... Ts>
struct Tuple : TupleImpl<std::index_sequence_for<Ts...>, Ts...> {
  using Base = TupleImpl<std::index_sequence_for<Ts...>, Ts...>;
  constexpr Tuple(Ts... vs) : Base(vs...) {}
  static constexpr std::size_t size = sizeof...(Ts);
};

template <std::size_t I, typename T>
constexpr T &get_leaf(TupleLeaf<I, T> &l) { return l.value; }
template <std::size_t I, typename... Ts>
constexpr auto &get(Tuple<Ts...> &t) { return get_leaf<I>(t); }

template <typename F, typename... Ts, std::size_t... Is>
constexpr auto apply_impl(F &&f, Tuple<Ts...> &t, std::index_sequence<Is...>) { return f(get<Is>(t)...); }
template <typename F, typename... Ts>
constexpr auto apply(F &&f, Tuple<Ts...> &t) { return apply_impl(f, t, std::index_sequence_for<Ts...>{}); }

// Type-safe formatter: each "{}" consumes one argument, type selects the spec.
inline int put(char *out, std::size_t n, int v) { return std::snprintf(out, n, "%d", v); }
inline int put(char *out, std::size_t n, long v) { return std::snprintf(out, n, "%ld", v); }
inline int put(char *out, std::size_t n, double v) { return std::snprintf(out, n, "%g", v); }
inline int put(char *out, std::size_t n, const char *v) { return std::snprintf(out, n, "%s", v); }
inline int put(char *out, std::size_t n, char v) { return std::snprintf(out, n, "%c", v); }

inline std::size_t format_to(char *out, std::size_t n, const char *fmt) {
  std::size_t w = 0;
  while (*fmt && w + 1 < n) out[w++] = *fmt++;
  if (n) out[w] = '\0';
  return w;
}

template <typename A, typename... Rest>
std::size_t format_to(char *out, std::size_t n, const char *fmt, A a, Rest... rest) {
  std::size_t w = 0;
  while (*fmt && w + 1 < n) {
    if (fmt[0] == '{' && fmt[1] == '}') {
      int k = put(out + w, n - w, a);
      w += k > 0 ? std::size_t(k) : 0;
      if (w >= n) w = n - 1;
      return w + format_to(out + w, n - w, fmt + 2, rest...);
    }
    out[w++] = *fmt++;
  }
  if (n) out[w] = '\0';
  return w;
}

int t07_tuple_sum() {
  Tuple<int, long, short> t(1, 20L, short(300));
  get<0>(t) += 4;
  return static_cast<int>(apply([](auto... xs) { return (xs + ...); }, t));
}

std::size_t t07_format(char *buf, std::size_t n, int a, double b, const char *s) {
  return format_to(buf, n, "a={} b={} s={} c={} l={}", a, b, s, 'x', 42L);
}
