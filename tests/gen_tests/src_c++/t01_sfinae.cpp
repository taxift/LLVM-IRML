// SFINAE with std::enable_if and type traits.
#include <cstddef>
#include <cstdint>
#include <type_traits>

// Integral overload: bitwise mix.
template <typename T>
typename std::enable_if<std::is_integral<T>::value, T>::type
transform_elem(T x) {
  return static_cast<T>((x ^ (x >> 1)) + 3);
}

// Floating-point overload: affine.
template <typename T>
typename std::enable_if<std::is_floating_point<T>::value, T>::type
transform_elem(T x) {
  return x * T(1.5) + T(0.25);
}

// Detection idiom: does T have a nested value_type and size()?
template <typename T, typename = void>
struct has_size : std::false_type {};
template <typename T>
struct has_size<T, std::void_t<decltype(std::declval<const T &>().size())>>
    : std::true_type {};

template <typename T, std::size_t N>
struct FixedBuf {
  T data[N];
  constexpr std::size_t size() const { return N; }
};

template <typename C, std::enable_if_t<has_size<C>::value, int> = 0>
std::size_t length_of(const C &c) { return c.size(); }

template <typename T, std::size_t N>
std::size_t length_of(const T (&)[N]) { return N; }

template <typename T>
void transform_array(T *__restrict dst, const T *__restrict src, std::size_t n) {
  for (std::size_t i = 0; i < n; ++i)
    dst[i] = transform_elem(src[i]);
}

// Only enabled for arithmetic types; sums with a widened accumulator.
template <typename T, typename Acc = std::conditional_t<std::is_integral_v<T>, std::int64_t, double>>
std::enable_if_t<std::is_arithmetic_v<T>, Acc> sum_widened(const T *p, std::size_t n) {
  Acc s = 0;
  for (std::size_t i = 0; i < n; ++i)
    s += static_cast<Acc>(p[i]);
  return s;
}

template void transform_array<int>(int *, const int *, std::size_t);
template void transform_array<std::uint16_t>(std::uint16_t *, const std::uint16_t *, std::size_t);
template void transform_array<float>(float *, const float *, std::size_t);
template void transform_array<double>(double *, const double *, std::size_t);
template std::int64_t sum_widened<int>(const int *, std::size_t);
template double sum_widened<float>(const float *, std::size_t);

extern "C" std::size_t t01_lengths() {
  FixedBuf<int, 17> fb{};
  int raw[9] = {};
  return length_of(fb) + length_of(raw);
}
