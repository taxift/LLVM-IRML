// Expression templates for lazy vector arithmetic.
#include <cstddef>

template <typename E>
struct VecExpr {
  const E &self() const { return static_cast<const E &>(*this); }
  float operator[](std::size_t i) const { return self()[i]; }
  std::size_t size() const { return self().size(); }
};

struct VecRef : VecExpr<VecRef> {
  float *d;
  std::size_t n;
  VecRef(float *p, std::size_t len) : d(p), n(len) {}
  float operator[](std::size_t i) const { return d[i]; }
  std::size_t size() const { return n; }

  template <typename E>
  VecRef &operator=(const VecExpr<E> &e) {
    const E &x = e.self();
    for (std::size_t i = 0; i < n; ++i) d[i] = x[i];
    return *this;
  }
};

template <typename L, typename R, typename Op>
struct BinExpr : VecExpr<BinExpr<L, R, Op>> {
  const L &l;
  const R &r;
  BinExpr(const L &a, const R &b) : l(a), r(b) {}
  float operator[](std::size_t i) const { return Op::apply(l[i], r[i]); }
  std::size_t size() const { return l.size(); }
};

template <typename E>
struct ScaleExpr : VecExpr<ScaleExpr<E>> {
  float s;
  const E &e;
  ScaleExpr(float k, const E &x) : s(k), e(x) {}
  float operator[](std::size_t i) const { return s * e[i]; }
  std::size_t size() const { return e.size(); }
};

struct AddOp { static float apply(float a, float b) { return a + b; } };
struct SubOp { static float apply(float a, float b) { return a - b; } };
struct MulOp { static float apply(float a, float b) { return a * b; } };

template <typename L, typename R>
BinExpr<L, R, AddOp> operator+(const VecExpr<L> &a, const VecExpr<R> &b) { return {a.self(), b.self()}; }
template <typename L, typename R>
BinExpr<L, R, SubOp> operator-(const VecExpr<L> &a, const VecExpr<R> &b) { return {a.self(), b.self()}; }
template <typename L, typename R>
BinExpr<L, R, MulOp> operator*(const VecExpr<L> &a, const VecExpr<R> &b) { return {a.self(), b.self()}; }
template <typename E>
ScaleExpr<E> operator*(float s, const VecExpr<E> &e) { return {s, e.self()}; }

// out = a*x + y  (saxpy) via a single fused loop.
void t04_saxpy(float *__restrict out, const float *__restrict x, const float *__restrict y,
               float a, std::size_t n) {
  VecRef o(out, n), vx(const_cast<float *>(x), n), vy(const_cast<float *>(y), n);
  o = a * vx + vy;
}

// out = (a + b) * (c - d) + 0.5 * a
void t04_combo(float *__restrict out, const float *__restrict a, const float *__restrict b,
               const float *__restrict c, const float *__restrict d, std::size_t n) {
  VecRef o(out, n), va(const_cast<float *>(a), n), vb(const_cast<float *>(b), n),
      vc(const_cast<float *>(c), n), vd(const_cast<float *>(d), n);
  o = (va + vb) * (vc - vd) + 0.5f * va;
}
