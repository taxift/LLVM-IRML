#include <map>
#include <string>
#include <iterator>

int map_word_count(const std::string *words, int n) {
  std::map<std::string, int> counts;
  for (int i = 0; i < n; ++i) ++counts[words[i]];
  int best = 0;
  for (const auto &[w, c] : counts) if (c > best) best = c;
  return best;
}

long map_range_sum(const std::map<int, long> &m, int lo, int hi) {
  long s = 0;
  for (auto it = m.lower_bound(lo); it != m.end() && it->first < hi; ++it) s += it->second;
  return s;
}

int multimap_group(int n) {
  std::multimap<int, int> mm;
  for (int i = 0; i < n; ++i) mm.emplace(i % 7, i);
  auto [b, e] = mm.equal_range(3);
  int s = 0;
  for (auto it = b; it != e; ++it) s += it->second;
  return s + static_cast<int>(mm.count(5));
}

bool map_try_emplace(std::map<int, std::string> &m, int k) {
  auto [it, inserted] = m.try_emplace(k, "value");
  it->second += "!";
  m.insert_or_assign(k + 1, std::string("next"));
  return inserted;
}

int map_erase_if_even(std::map<int, int> &m) {
  for (auto it = m.begin(); it != m.end();)
    it = (it->second % 2 == 0) ? m.erase(it) : std::next(it);
  return static_cast<int>(m.size());
}
