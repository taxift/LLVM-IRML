#include <span>
#include <cstddef>
#include <array>

float span_dot(std::span<const float> a, std::span<const float> b) {
  float s = 0.0f;
  std::size_t n = a.size() < b.size() ? a.size() : b.size();
  for (std::size_t i = 0; i < n; ++i) s += a[i] * b[i];
  return s;
}

void span_saxpy(std::span<float> y, std::span<const float> x, float a) {
  for (std::size_t i = 0; i < y.size() && i < x.size(); ++i) y[i] += a * x[i];
}

int span_subspan_sum(std::span<const int> s) {
  if (s.size() < 4) return 0;
  int t = 0;
  for (int v : s.subspan(1, s.size() - 2)) t += v;
  return t + s.first(1)[0] - s.last(1)[0];
}

int span_fixed(std::span<int, 8> s) {
  int t = 0;
  for (int &v : s) { v += 1; t += v; }
  return t;
}

int span_from_array() {
  std::array<int, 8> a{1, 2, 3, 4, 5, 6, 7, 8};
  return span_fixed(std::span<int, 8>(a));
}

std::size_t span_bytes(std::span<const double> s) {
  return std::as_bytes(s).size();
}
