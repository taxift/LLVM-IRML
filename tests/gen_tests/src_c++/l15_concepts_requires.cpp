// C++20 concepts, requires-clauses, requires-expressions, and constrained overloads.
#include <concepts>
#include <type_traits>

template <typename T>
concept Numeric = std::integral<T> || std::floating_point<T>;

template <typename T>
concept HasSize = requires(const T &t) {
  { t.size() } -> std::convertible_to<int>;
};

template <typename T>
concept Incrementable = requires(T t) { ++t; t++; };

template <Numeric T> T square(T x) { return x * x; }

template <typename T>
  requires std::integral<T> && (sizeof(T) >= 4)
T halve(T x) { return x / 2; }

template <typename T>
  requires std::floating_point<T>
T halve(T x) { return x * T(0.5); }

int measure(const HasSize auto &c) { return c.size() * 2; }
int measure(const auto &) { return -1; }

template <Incrementable T> T bump3(T t) { ++t; t++; ++t; return t; }

struct Box { int n; int size() const { return n; } };

template <typename T> constexpr bool is_numeric_v = Numeric<T>;

int sq_int(int x) { return square(x); }
double sq_double(double x) { return square(x); }
long halve_long(long x) { return halve(x); }
float halve_float(float x) { return halve(x); }
int measure_box(const Box &b) { return measure(b); }
int measure_int(int x) { return measure(x); }
int *bump_ptr(int *p) { return bump3(p); }
int numeric_flags() { return is_numeric_v<int> + is_numeric_v<Box> * 2 + is_numeric_v<double> * 4; }
