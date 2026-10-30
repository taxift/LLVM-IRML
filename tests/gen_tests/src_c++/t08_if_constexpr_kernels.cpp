// if constexpr dispatch over scalar types, explicitly instantiated kernels.
#include <cstddef>
#include <cstdint>
#include <limits>
#include <type_traits>

template <typename T>
using wide_t = std::conditional_t<std::is_floating_point_v<T>, T,
               std::conditional_t<(sizeof(T) < 4), std::int32_t, T>>;

// Elementwise: integers saturate-add (small) or wrap-add with shift; floats fma-like.
template <typename T>
void kernel(T *__restrict dst, const T *__restrict a, const T *__restrict b, std::size_t n) {
  for (std::size_t i = 0; i < n; ++i) {
    if constexpr (std::is_floating_point_v<T>) {
      dst[i] = a[i] * b[i] + T(0.5) * a[i];
    } else if constexpr (sizeof(T) <= 2) {
      wide_t<T> s = wide_t<T>(a[i]) + wide_t<T>(b[i]);
      constexpr wide_t<T> lo = std::numeric_limits<T>::min(), hi = std::numeric_limits<T>::max();
      dst[i] = static_cast<T>(s < lo ? lo : (s > hi ? hi : s));
    } else if constexpr (sizeof(T) == 4) {
      dst[i] = static_cast<T>((a[i] + b[i]) >> 1);
    } else {
      dst[i] = a[i] ^ (b[i] << 3);
    }
  }
}

template <typename T>
auto reduce(const T *a, std::size_t n) {
  if constexpr (std::is_integral_v<T>) {
    std::int64_t s = 0;
    for (std::size_t i = 0; i < n; ++i) s += a[i];
    return s;
  } else {
    T m = a[0];
    for (std::size_t i = 1; i < n; ++i) m = a[i] > m ? a[i] : m;
    return m;
  }
}

template <typename T>
constexpr const char *type_name() {
  if constexpr (std::is_same_v<T, std::int8_t>) return "i8";
  else if constexpr (std::is_same_v<T, std::int16_t>) return "i16";
  else if constexpr (std::is_same_v<T, std::int32_t>) return "i32";
  else if constexpr (std::is_same_v<T, std::int64_t>) return "i64";
  else if constexpr (std::is_same_v<T, float>) return "f32";
  else return "f64";
}

#define T08_INST(T)                                                             \
  template void kernel<T>(T *, const T *, const T *, std::size_t);              \
  template auto reduce<T>(const T *, std::size_t);                              \
  template const char *type_name<T>();

T08_INST(std::int8_t)
T08_INST(std::int16_t)
T08_INST(std::int32_t)
T08_INST(std::int64_t)
T08_INST(float)
T08_INST(double)

const char *t08_name(int k) {
  switch (k) {
  case 0: return type_name<std::int8_t>();
  case 1: return type_name<std::int16_t>();
  case 2: return type_name<std::int32_t>();
  case 3: return type_name<std::int64_t>();
  case 4: return type_name<float>();
  default: return type_name<double>();
  }
}
