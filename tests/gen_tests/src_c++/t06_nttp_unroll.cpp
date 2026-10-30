// Non-type template parameters: array sizes and unrolling via std::index_sequence.
#include <array>
#include <cstddef>
#include <cstdint>
#include <utility>

template <typename T, std::size_t N, std::size_t... Is>
constexpr T dot_unrolled(const T *a, const T *b, std::index_sequence<Is...>) {
  return ((a[Is] * b[Is]) + ... + T(0));
}

template <typename T, std::size_t N>
constexpr T dot_fixed(const std::array<T, N> &a, const std::array<T, N> &b) {
  return dot_unrolled<T, N>(a.data(), b.data(), std::make_index_sequence<N>{});
}

template <std::size_t N, typename F, std::size_t... Is>
void static_for_impl(F &&f, std::index_sequence<Is...>) { (f(std::integral_constant<std::size_t, Is>{}), ...); }

template <std::size_t N, typename F>
void static_for(F &&f) { static_for_impl<N>(std::forward<F>(f), std::make_index_sequence<N>{}); }

// FIR filter with compile-time tap count; inner loop fully unrolled.
template <std::size_t Taps>
void fir(float *__restrict out, const float *__restrict in, const float (&coef)[Taps], std::size_t n) {
  for (std::size_t i = 0; i < n; ++i) {
    float acc = 0.f;
    static_for<Taps>([&](auto k) { acc += coef[k] * in[i + k]; });
    out[i] = acc;
  }
}

template <int Shift, unsigned Mask>
void shift_mask(std::uint32_t *p, std::size_t n) {
  static_assert(Shift >= 0 && Shift < 32, "bad shift");
  for (std::size_t i = 0; i < n; ++i) p[i] = (p[i] >> Shift) & Mask;
}

template <typename T, std::size_t N>
constexpr std::array<T, N> make_iota() {
  std::array<T, N> r{};
  for (std::size_t i = 0; i < N; ++i) r[i] = T(i);
  return r;
}

static_assert(dot_fixed(make_iota<int, 5>(), make_iota<int, 5>()) == 30, "dot");

template void fir<4>(float *, const float *, const float (&)[4], std::size_t);
template void fir<8>(float *, const float *, const float (&)[8], std::size_t);
template void shift_mask<3, 0xFFu>(std::uint32_t *, std::size_t);
template void shift_mask<16, 0x7FFFu>(std::uint32_t *, std::size_t);

double t06_dot8(const std::array<double, 8> &a, const std::array<double, 8> &b) { return dot_fixed(a, b); }
int t06_dot16(const std::array<int, 16> &a, const std::array<int, 16> &b) { return dot_fixed(a, b); }
