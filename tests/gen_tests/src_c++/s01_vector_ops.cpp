#include <vector>
#include <algorithm>
#include <cstddef>

struct Point { int x, y; Point(int a, int b) : x(a), y(b) {} };

std::size_t vector_growth(int n) {
  std::vector<int> v;
  std::size_t reallocs = 0, cap = v.capacity();
  for (int i = 0; i < n; ++i) {
    v.push_back(i);
    if (v.capacity() != cap) { ++reallocs; cap = v.capacity(); }
  }
  return reallocs;
}

long vector_emplace_sum(int n) {
  std::vector<Point> pts;
  pts.reserve(static_cast<std::size_t>(n));
  for (int i = 0; i < n; ++i) pts.emplace_back(i, 2 * i);
  long s = 0;
  for (const Point &p : pts) s += p.x * p.y;
  return s;
}

std::size_t vector_erase_remove(std::vector<int> &v, int value) {
  v.erase(std::remove(v.begin(), v.end(), value), v.end());
  return v.size();
}

std::size_t vector_erase_odd(std::vector<int> &v) {
  v.erase(std::remove_if(v.begin(), v.end(), [](int x) { return x & 1; }), v.end());
  v.shrink_to_fit();
  return v.capacity();
}

void vector_scale(std::vector<float> &v, float k) {
  for (float &x : v) x *= k;
}

int vector_insert_front(int n) {
  std::vector<int> v{1, 2, 3};
  for (int i = 0; i < n; ++i) v.insert(v.begin(), i);
  return v.front() + v.back();
}
