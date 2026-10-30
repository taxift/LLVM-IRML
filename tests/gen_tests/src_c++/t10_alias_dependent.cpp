// Alias templates and dependent names (typename / template disambiguators).
#include <cstddef>
#include <cstdint>
#include <type_traits>

template <typename T>
struct Allocatorish {
  template <typename U> struct rebind { using other = Allocatorish<U>; };
  using value_type = T;
};

template <typename T, typename Alloc = Allocatorish<T>>
struct Container {
  using value_type = T;
  using allocator_type = Alloc;
  using size_type = std::size_t;
  template <typename U>
  using rebound = Container<U, typename Alloc::template rebind<U>::other>;

  template <std::size_t K>
  static constexpr T scale(T x) { return x * static_cast<T>(K); }
};

template <typename C> using value_t = typename C::value_type;
template <typename C, typename U> using rebind_t = typename C::template rebound<U>;
template <typename T> using ptr_t = T *;
template <typename T> using unsigned_of = std::make_unsigned_t<T>;

template <typename C>
struct Algo {
  using V = value_t<C>;
  // Dependent member template call needs 'template'.
  static void scale_all(ptr_t<V> p, typename C::size_type n) {
    for (typename C::size_type i = 0; i < n; ++i)
      p[i] = C::template scale<3>(p[i]);
  }
};

template <typename T>
struct Holder {
  template <typename U> U as() const { return static_cast<U>(v); }
  T v;
};

template <typename T>
double convert_sum(const Holder<T> *h, std::size_t n) {
  double s = 0;
  for (std::size_t i = 0; i < n; ++i) s += h[i].template as<double>();
  return s;
}

template <typename T>
void to_unsigned(unsigned_of<T> *__restrict out, const T *__restrict in, std::size_t n) {
  for (std::size_t i = 0; i < n; ++i)
    out[i] = static_cast<unsigned_of<T>>(in[i]) * 2654435761u;
}

using CI = Container<int>;
using CF = rebind_t<CI, float>;
static_assert(std::is_same_v<value_t<CF>, float>);
static_assert(std::is_same_v<CF::allocator_type, Allocatorish<float>>);

template struct Algo<CI>;
template struct Algo<CF>;
template double convert_sum<int>(const Holder<int> *, std::size_t);
template double convert_sum<float>(const Holder<float> *, std::size_t);
template void to_unsigned<std::int32_t>(std::uint32_t *, const std::int32_t *, std::size_t);
template void to_unsigned<std::int64_t>(std::uint64_t *, const std::int64_t *, std::size_t);

void t10_scale_floats(float *p, std::size_t n) { Algo<CF>::scale_all(p, n); }
