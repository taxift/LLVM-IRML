#include <vector>
#include <numeric>
#include <algorithm>
std::vector<int> scaled(const std::vector<int> &v, int k) {
  std::vector<int> out(v.size());
  std::transform(v.begin(), v.end(), out.begin(), [k](int x) { return x * k + 1; });
  return out;
}
long total(const std::vector<long> &v) { return std::accumulate(v.begin(), v.end(), 0L); }
void clampv(std::vector<float> &v, float lo, float hi) { for (auto &x : v) x = std::clamp(x, lo, hi); }
double dot(const std::vector<double> &a, const std::vector<double> &b) {
  return std::inner_product(a.begin(), a.end(), b.begin(), 0.0);
}
