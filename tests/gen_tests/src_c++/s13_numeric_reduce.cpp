#include <numeric>
#include <vector>
#include <functional>

long num_accumulate(const std::vector<int> &v) {
  return std::accumulate(v.begin(), v.end(), 0L);
}

double num_reduce(const std::vector<double> &v) {
  return std::reduce(v.begin(), v.end(), 0.0);
}

float num_dot(const std::vector<float> &a, const std::vector<float> &b) {
  return std::transform_reduce(a.begin(), a.end(), b.begin(), 0.0f);
}

long num_sum_squares(const std::vector<int> &v) {
  return std::transform_reduce(v.begin(), v.end(), 0L, std::plus<>(),
                               [](int x) { return static_cast<long>(x) * x; });
}

void num_prefix(const std::vector<int> &in, std::vector<int> &out) {
  out.resize(in.size());
  std::inclusive_scan(in.begin(), in.end(), out.begin());
}

void num_exclusive(const std::vector<int> &in, std::vector<int> &out) {
  out.resize(in.size());
  std::exclusive_scan(in.begin(), in.end(), out.begin(), 0);
}

void num_adjacent_diff(const std::vector<int> &in, std::vector<int> &out) {
  out.resize(in.size());
  std::adjacent_difference(in.begin(), in.end(), out.begin());
}

int num_inner_product(const int *a, const int *b, int n) {
  return std::inner_product(a, a + n, b, 0);
}
