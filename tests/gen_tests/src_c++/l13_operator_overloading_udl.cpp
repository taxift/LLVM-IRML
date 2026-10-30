// Operator overloading and user-defined literals.
#include <cstddef>

struct Vec3 {
  float x, y, z;
  Vec3 operator+(const Vec3 &o) const { return {x + o.x, y + o.y, z + o.z}; }
  Vec3 operator-() const { return {-x, -y, -z}; }
  Vec3 &operator+=(const Vec3 &o) { x += o.x; y += o.y; z += o.z; return *this; }
  float operator*(const Vec3 &o) const { return x * o.x + y * o.y + z * o.z; }
  float &operator[](int i) { return i == 0 ? x : i == 1 ? y : z; }
  bool operator==(const Vec3 &o) const { return x == o.x && y == o.y && z == o.z; }
  explicit operator bool() const { return x != 0 || y != 0 || z != 0; }
};
Vec3 operator*(float k, const Vec3 &v) { return {k * v.x, k * v.y, k * v.z}; }

struct Meters { double v; };
constexpr Meters operator""_m(long double v) { return {static_cast<double>(v)}; }
constexpr Meters operator""_km(unsigned long long v) { return {v * 1000.0}; }
Meters operator+(Meters a, Meters b) { return {a.v + b.v}; }

constexpr unsigned long long operator""_kib(unsigned long long v) { return v * 1024; }
std::size_t operator""_len(const char *, std::size_t n) { return n; }

struct Counter {
  int n = 0;
  Counter &operator++() { ++n; return *this; }
  Counter operator++(int) { Counter c = *this; ++n; return c; }
  int operator()(int k) const { return n * k; }
};

Vec3 combine(const Vec3 &a, const Vec3 &b, float k) { Vec3 r = a + -b; r += k * a; return r; }
float dot_sum(const Vec3 *v, int n) { float s = 0; for (int i = 0; i + 1 < n; ++i) s += v[i] * v[i + 1]; return s; }
float index_sum(Vec3 &v) { return v[0] + v[1] + v[2]; }
bool truthy(const Vec3 &v) { return static_cast<bool>(v) && !(v == Vec3{1, 2, 3}); }
double distance() { return (1.5_m + 2_km + 0.25_m).v; }
unsigned long long buffer_size() { return 64_kib; }
std::size_t literal_len() { return "hello world"_len; }
int count_up(Counter &c) { c++; ++c; return c(3); }
