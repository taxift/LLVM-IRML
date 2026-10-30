#include <deque>
#include <numeric>

long deque_push_both(int n) {
  std::deque<long> d;
  for (int i = 0; i < n; ++i) {
    if (i % 2) d.push_back(i);
    else d.push_front(i);
  }
  return std::accumulate(d.begin(), d.end(), 0L);
}

int deque_sliding_max(const int *a, int n, int k) {
  std::deque<int> idx;
  int total = 0;
  for (int i = 0; i < n; ++i) {
    while (!idx.empty() && idx.front() <= i - k) idx.pop_front();
    while (!idx.empty() && a[idx.back()] <= a[i]) idx.pop_back();
    idx.push_back(i);
    if (i >= k - 1) total += a[idx.front()];
  }
  return total;
}

int deque_rotate(std::deque<int> &d, int steps) {
  for (int i = 0; i < steps && !d.empty(); ++i) {
    int x = d.front();
    d.pop_front();
    d.push_back(x);
  }
  return d.empty() ? -1 : d[d.size() / 2];
}

void deque_resize_fill(std::deque<double> &d, std::size_t n, double v) {
  d.resize(n);
  for (auto &x : d) x = v;
  d.shrink_to_fit();
}
