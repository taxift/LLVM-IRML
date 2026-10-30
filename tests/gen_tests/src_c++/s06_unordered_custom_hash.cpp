#include <unordered_map>
#include <unordered_set>
#include <cstddef>
#include <functional>

struct Key { int a, b; bool operator==(const Key &o) const { return a == o.a && b == o.b; } };

struct KeyHash {
  std::size_t operator()(const Key &k) const noexcept {
    std::size_t h = std::hash<int>{}(k.a);
    return h ^ (std::hash<int>{}(k.b) + 0x9e3779b97f4a7c15ULL + (h << 6) + (h >> 2));
  }
};

int umap_grid_count(int n) {
  std::unordered_map<Key, int, KeyHash> grid;
  grid.reserve(static_cast<std::size_t>(n) * 2);
  for (int i = 0; i < n; ++i) ++grid[Key{i % 10, i % 13}];
  int maxv = 0;
  for (const auto &kv : grid) if (kv.second > maxv) maxv = kv.second;
  return maxv;
}

bool uset_has_pair_sum(const int *a, int n, int target) {
  std::unordered_set<int> seen;
  for (int i = 0; i < n; ++i) {
    if (seen.count(target - a[i])) return true;
    seen.insert(a[i]);
  }
  return false;
}

std::size_t uset_custom(int n) {
  std::unordered_set<Key, KeyHash> s;
  for (int i = 0; i < n; ++i) s.insert(Key{i & 15, i >> 4});
  s.erase(Key{0, 0});
  return s.bucket_count() + s.size();
}

float umap_load(int n) {
  std::unordered_map<long, long> m;
  m.max_load_factor(0.5f);
  for (long i = 0; i < n; ++i) m.emplace(i * 31, i);
  return m.load_factor();
}
