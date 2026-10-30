#include <algorithm>
#include <numeric>
#include <vector>
#include <utility>
#include <string>

bool alg_binary_search(const std::vector<int> &v, int x) {
  return std::binary_search(v.begin(), v.end(), x);
}

long alg_lower_upper(const std::vector<int> &v, int x) {
  auto lo = std::lower_bound(v.begin(), v.end(), x);
  auto hi = std::upper_bound(v.begin(), v.end(), x);
  return (hi - lo) * 1000 + (lo - v.begin());
}

std::size_t alg_unique(std::vector<int> &v) {
  std::sort(v.begin(), v.end());
  v.erase(std::unique(v.begin(), v.end()), v.end());
  return v.size();
}

void alg_rotate(std::vector<int> &v, std::size_t k) {
  if (v.empty()) return;
  std::rotate(v.begin(), v.begin() + static_cast<long>(k % v.size()), v.end());
}

void alg_iota(std::vector<int> &v, int start) {
  std::iota(v.begin(), v.end(), start);
}

long alg_gcd_lcm(long a, long b) {
  return std::gcd(a, b) + std::lcm(a, b);
}

int alg_pair_swap_move(int a, int b) {
  std::pair<int, std::string> p{a, "first"}, q{b, "second"};
  std::swap(p, q);
  std::string moved = std::move(q.second);
  return p.first * 10 + q.first + static_cast<int>(moved.size());
}

std::pair<int, int> alg_minmax(const std::vector<int> &v) {
  auto [mn, mx] = std::minmax_element(v.begin(), v.end());
  return {*mn, *mx};
}
