// Policy-based design with template template parameters.
#include <cstddef>
#include <cstdint>

// Storage policies, parameterized on element type.
template <typename T>
struct HeapStorage {
  T *buf = nullptr;
  std::size_t cap = 0;
  void reserve(std::size_t n) {
    if (n <= cap) return;
    T *nb = new T[n];
    for (std::size_t i = 0; i < cap; ++i) nb[i] = buf[i];
    delete[] buf;
    buf = nb;
    cap = n;
  }
  ~HeapStorage() { delete[] buf; }
};

template <typename T>
struct InlineStorage {
  T buf[64];
  std::size_t cap = 64;
  void reserve(std::size_t) {}
};

// Bounds / overflow policies.
struct NoCheck { static bool ok(std::size_t, std::size_t) { return true; } };
struct Saturate { static bool ok(std::size_t i, std::size_t cap) { return i < cap; } };

// Combine policies.
template <typename T> struct SumReduce { static T init() { return T(0); } static T step(T a, T b) { return a + b; } };
template <typename T> struct MaxReduce { static T init() { return T(-1e30); } static T step(T a, T b) { return a > b ? a : b; } };

template <typename T, template <typename> class Storage, class Check, template <typename> class Reduce>
class Accumulator : private Storage<T> {
  std::size_t n_ = 0;
public:
  void push(T v) {
    if (n_ == this->cap) this->reserve(this->cap ? this->cap * 2 : 16);
    if (Check::ok(n_, this->cap)) this->buf[n_++] = v;
  }
  T reduce() const {
    T acc = Reduce<T>::init();
    for (std::size_t i = 0; i < n_; ++i) acc = Reduce<T>::step(acc, this->buf[i]);
    return acc;
  }
  std::size_t size() const { return n_; }
};

template class Accumulator<double, HeapStorage, NoCheck, SumReduce>;
template class Accumulator<float, InlineStorage, Saturate, MaxReduce>;
template class Accumulator<std::int32_t, HeapStorage, Saturate, SumReduce>;

double t05_sum(const double *p, std::size_t n) {
  Accumulator<double, HeapStorage, NoCheck, SumReduce> acc;
  for (std::size_t i = 0; i < n; ++i) acc.push(p[i]);
  return acc.reduce();
}

float t05_max_inline(const float *p, std::size_t n) {
  Accumulator<float, InlineStorage, Saturate, MaxReduce> acc;
  for (std::size_t i = 0; i < n; ++i) acc.push(p[i]);
  return acc.reduce();
}
