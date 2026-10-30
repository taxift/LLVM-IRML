#include <ranges>
#include <vector>
#include <algorithm>

int ranges_filter_transform(const std::vector<int> &v) {
  int s = 0;
  for (int x : v | std::views::filter([](int x) { return x % 2 == 0; })
                 | std::views::transform([](int x) { return x * x; }))
    s += x;
  return s;
}

int ranges_take_drop(const std::vector<int> &v) {
  int s = 0;
  for (int x : v | std::views::drop(2) | std::views::take(5)) s += x;
  return s;
}

long ranges_iota_sum(int n) {
  long s = 0;
  for (int i : std::views::iota(0, n) | std::views::reverse) s += i;
  return s;
}

void ranges_sort(std::vector<int> &v) {
  std::ranges::sort(v, std::ranges::greater{});
}

bool ranges_any_negative(const std::vector<int> &v) {
  return std::ranges::any_of(v, [](int x) { return x < 0; });
}

int ranges_find_max(const std::vector<int> &v) {
  auto it = std::ranges::max_element(v);
  return it == v.end() ? 0 : *it;
}

long ranges_count_if(const std::vector<int> &v) {
  return std::ranges::count_if(v, [](int x) { return x > 10; });
}
