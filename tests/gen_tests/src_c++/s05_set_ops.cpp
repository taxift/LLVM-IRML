#include <set>
#include <algorithm>
#include <iterator>
#include <vector>

struct ByAbs {
  bool operator()(int a, int b) const { return (a < 0 ? -a : a) < (b < 0 ? -b : b); }
};

int set_dedupe(const int *a, int n) {
  std::set<int> s(a, a + n);
  return static_cast<int>(s.size());
}

int set_custom_compare(int n) {
  std::set<int, ByAbs> s;
  for (int i = -n; i <= n; ++i) s.insert(i);
  return static_cast<int>(s.size()) + *s.rbegin();
}

std::size_t set_intersection_size(const std::set<int> &a, const std::set<int> &b) {
  std::vector<int> out;
  std::set_intersection(a.begin(), a.end(), b.begin(), b.end(), std::back_inserter(out));
  return out.size();
}

std::size_t set_union_size(const std::set<int> &a, const std::set<int> &b) {
  std::vector<int> out;
  std::set_union(a.begin(), a.end(), b.begin(), b.end(), std::back_inserter(out));
  return out.size();
}

int multiset_median(const int *a, int n) {
  std::multiset<int> ms(a, a + n);
  if (ms.empty()) return 0;
  auto it = ms.begin();
  std::advance(it, ms.size() / 2);
  return *it;
}

int set_upper_neighbor(const std::set<int> &s, int x) {
  auto it = s.upper_bound(x);
  return it == s.end() ? -1 : *it;
}
