// CRTP: static polymorphism, mixins, and compile-time interface dispatch.
template <typename Derived> struct Counter {
  static inline int created = 0;
  Counter() { ++created; }
};

template <typename Derived> struct Comparable {
  friend bool operator!=(const Derived &a, const Derived &b) { return !(a == b); }
  friend bool operator>(const Derived &a, const Derived &b) { return b < a; }
  friend bool operator<=(const Derived &a, const Derived &b) { return !(b < a); }
};

template <typename Derived> struct Shape {
  double area() const { return static_cast<const Derived *>(this)->area_impl(); }
  double scaled(double k) const { return k * area(); }
};

struct Sq : Shape<Sq>, Comparable<Sq>, Counter<Sq> {
  double s;
  explicit Sq(double s) : s(s) {}
  double area_impl() const { return s * s; }
  friend bool operator==(const Sq &a, const Sq &b) { return a.s == b.s; }
  friend bool operator<(const Sq &a, const Sq &b) { return a.s < b.s; }
};

struct Tri : Shape<Tri>, Counter<Tri> {
  double b, h;
  Tri(double b, double h) : b(b), h(h) {}
  double area_impl() const { return 0.5 * b * h; }
};

template <typename D> double total(const Shape<D> *arr, int n, double k) {
  double t = 0;
  for (int i = 0; i < n; ++i) t += arr[i].scaled(k);
  return t;
}

double total_squares(const Sq *s, int n) { return total<Sq>(s, n, 2.0); }
double total_tris(const Tri *t, int n) { return total<Tri>(t, n, 1.0); }
bool cmp_squares(const Sq &a, const Sq &b) { return (a > b) || (a != b && a <= b); }
int created_count() { Sq a(1); Tri t(1, 2); return Counter<Sq>::created + Counter<Tri>::created; }
