#include <array>
#include <cstddef>
template <class T, std::size_t N> T hsum(const std::array<T, N> &a) { T s{}; for (auto x : a) s += x; return s; }
template <class T> void axpy(T *__restrict y, const T *x, T a, int n) { for (int i = 0; i < n; ++i) y[i] += a * x[i]; }
template float hsum(const std::array<float, 32> &);
template int hsum(const std::array<int, 100> &);
template void axpy<double>(double *, const double *, double, int);
template void axpy<short>(short *, const short *, short, int);
