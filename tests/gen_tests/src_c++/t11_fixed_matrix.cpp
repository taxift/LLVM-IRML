// Templated fixed-dimension matrix with operator overloading.
#include <cstddef>

template <typename T, std::size_t R, std::size_t C>
struct Matrix {
  T m[R][C];

  T &operator()(std::size_t i, std::size_t j) { return m[i][j]; }
  const T &operator()(std::size_t i, std::size_t j) const { return m[i][j]; }

  static Matrix identity() {
    static_assert(R == C, "identity needs square matrix");
    Matrix r{};
    for (std::size_t i = 0; i < R; ++i) r.m[i][i] = T(1);
    return r;
  }

  Matrix &operator+=(const Matrix &o) {
    for (std::size_t i = 0; i < R; ++i)
      for (std::size_t j = 0; j < C; ++j) m[i][j] += o.m[i][j];
    return *this;
  }
  Matrix &operator*=(T s) {
    for (std::size_t i = 0; i < R; ++i)
      for (std::size_t j = 0; j < C; ++j) m[i][j] *= s;
    return *this;
  }
  Matrix<T, C, R> transpose() const {
    Matrix<T, C, R> t{};
    for (std::size_t i = 0; i < R; ++i)
      for (std::size_t j = 0; j < C; ++j) t.m[j][i] = m[i][j];
    return t;
  }
};

template <typename T, std::size_t R, std::size_t C>
Matrix<T, R, C> operator+(Matrix<T, R, C> a, const Matrix<T, R, C> &b) { return a += b; }

template <typename T, std::size_t R, std::size_t C>
Matrix<T, R, C> operator*(T s, Matrix<T, R, C> a) { return a *= s; }

template <typename T, std::size_t R, std::size_t K, std::size_t C>
Matrix<T, R, C> operator*(const Matrix<T, R, K> &a, const Matrix<T, K, C> &b) {
  Matrix<T, R, C> r{};
  for (std::size_t i = 0; i < R; ++i)
    for (std::size_t k = 0; k < K; ++k) {
      T aik = a.m[i][k];
      for (std::size_t j = 0; j < C; ++j) r.m[i][j] += aik * b.m[k][j];
    }
  return r;
}

template struct Matrix<float, 4, 4>;
template struct Matrix<double, 8, 8>;
template struct Matrix<float, 16, 16>;

using M4 = Matrix<float, 4, 4>;
using M16 = Matrix<float, 16, 16>;

void t11_mul4(M4 &out, const M4 &a, const M4 &b) { out = a * b; }
void t11_mul16(M16 &out, const M16 &a, const M16 &b) { out = a * b; }
void t11_axpy16(M16 &out, float s, const M16 &a, const M16 &b) { out = s * a + b; }

Matrix<double, 3, 5> t11_rect(const Matrix<double, 3, 7> &a, const Matrix<double, 7, 5> &b) { return a * b; }

float t11_trace_ata(const M4 &a) {
  M4 p = a.transpose() * a + M4::identity();
  float t = 0;
  for (std::size_t i = 0; i < 4; ++i) t += p(i, i);
  return t;
}
