#include <algorithm>
#include <vector>
#include <functional>

struct Rec { int key; int seq; };

void sort_desc(std::vector<int> &v) {
  std::sort(v.begin(), v.end(), std::greater<int>());
}

void sort_stable_by_key(std::vector<Rec> &v) {
  std::stable_sort(v.begin(), v.end(), [](const Rec &a, const Rec &b) { return a.key < b.key; });
}

int sort_nth_median(std::vector<int> v) {
  if (v.empty()) return 0;
  auto mid = v.begin() + static_cast<long>(v.size() / 2);
  std::nth_element(v.begin(), mid, v.end());
  return *mid;
}

long sort_partial_topk(std::vector<int> v, std::size_t k) {
  k = std::min(k, v.size());
  std::partial_sort(v.begin(), v.begin() + static_cast<long>(k), v.end(), std::greater<>());
  long s = 0;
  for (std::size_t i = 0; i < k; ++i) s += v[i];
  return s;
}

bool sort_is_sorted_abs(const std::vector<int> &v) {
  return std::is_sorted(v.begin(), v.end(), [](int a, int b) { return (a < 0 ? -a : a) < (b < 0 ? -b : b); });
}

void sort_by_two_keys(std::vector<Rec> &v) {
  std::sort(v.begin(), v.end(), [](const Rec &a, const Rec &b) {
    return a.key != b.key ? a.key > b.key : a.seq < b.seq;
  });
}
