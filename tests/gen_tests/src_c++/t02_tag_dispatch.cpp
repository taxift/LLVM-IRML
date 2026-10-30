// Tag dispatch: iterator categories and custom tags select implementations.
#include <cstddef>
#include <iterator>
#include <list>
#include <vector>

namespace detail {
template <typename It, typename D>
void advance_impl(It &it, D n, std::random_access_iterator_tag) { it += n; }

template <typename It, typename D>
void advance_impl(It &it, D n, std::bidirectional_iterator_tag) {
  if (n >= 0) while (n--) ++it;
  else while (n++) --it;
}

template <typename It, typename D>
void advance_impl(It &it, D n, std::input_iterator_tag) { while (n--) ++it; }
} // namespace detail

template <typename It, typename D>
void my_advance(It &it, D n) {
  detail::advance_impl(it, n, typename std::iterator_traits<It>::iterator_category{});
}

// Custom tags for kernel strategy selection.
struct scalar_tag {};
struct simd_tag : scalar_tag {};

template <typename T> struct kernel_traits { using tag = scalar_tag; };
template <> struct kernel_traits<float> { using tag = simd_tag; };
template <> struct kernel_traits<int> { using tag = simd_tag; };

template <typename T>
T dot_impl(const T *a, const T *b, std::size_t n, scalar_tag) {
  T s{};
  for (std::size_t i = 0; i < n; ++i) s = s + a[i] * b[i];
  return s;
}

template <typename T>
T dot_impl(const T *a, const T *b, std::size_t n, simd_tag) {
  // Simple countable loop with reassociation-friendly integer or fast path.
  T s{};
#pragma clang loop vectorize(enable)
  for (std::size_t i = 0; i < n; ++i) s += a[i] * b[i];
  return s;
}

template <typename T>
T dot(const T *a, const T *b, std::size_t n) {
  return dot_impl(a, b, n, typename kernel_traits<T>::tag{});
}

template int dot<int>(const int *, const int *, std::size_t);
template float dot<float>(const float *, const float *, std::size_t);
template long dot<long>(const long *, const long *, std::size_t);

int t02_vec_advance(const std::vector<int> &v, long k) {
  auto it = v.begin();
  my_advance(it, k);
  return *it;
}

int t02_list_advance(const std::list<int> &l, long k) {
  auto it = l.begin();
  my_advance(it, k);
  return *it;
}
