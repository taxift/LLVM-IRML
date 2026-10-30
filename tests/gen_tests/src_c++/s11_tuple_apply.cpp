#include <tuple>
#include <string>
#include <utility>
#include <map>

std::tuple<int, int, int> tuple_minmaxsum(const int *a, int n) {
  int mn = a[0], mx = a[0], s = 0;
  for (int i = 0; i < n; ++i) {
    mn = a[i] < mn ? a[i] : mn;
    mx = a[i] > mx ? a[i] : mx;
    s += a[i];
  }
  return {mn, mx, s};
}

int tuple_bindings(const int *a, int n) {
  auto [mn, mx, s] = tuple_minmaxsum(a, n);
  return mx - mn + s;
}

int tuple_apply_add(std::tuple<int, int, int> t) {
  return std::apply([](int x, int y, int z) { return x * y + z; }, t);
}

bool tuple_compare(int a, int b, int c, int d) {
  return std::tie(a, b) < std::tie(c, d);
}

std::size_t tuple_cat_size() {
  auto t = std::tuple_cat(std::make_tuple(1, 2.0), std::make_tuple('c', std::string("s")));
  return std::tuple_size_v<decltype(t)> + std::get<3>(t).size();
}

int tuple_map_bindings(const std::map<int, int> &m) {
  int s = 0;
  for (const auto &[k, v] : m) s += k * v;
  return s;
}

double tuple_get_by_type(const std::tuple<int, double, char> &t) {
  return std::get<double>(t) + std::get<int>(t) + std::get<char>(t);
}
