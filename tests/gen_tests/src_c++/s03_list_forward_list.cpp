#include <list>
#include <forward_list>

int list_splice_merge(int n) {
  std::list<int> a, b;
  for (int i = 0; i < n; ++i) { a.push_back(2 * i); b.push_back(2 * i + 1); }
  a.merge(b);
  std::list<int> c{100, 200};
  a.splice(a.begin(), c);
  a.remove_if([](int x) { return x % 3 == 0; });
  a.unique();
  return static_cast<int>(a.size());
}

long list_reverse_sum(std::list<long> &l) {
  l.reverse();
  long s = 0, w = 1;
  for (long x : l) s += x * w++;
  return s;
}

int forward_list_ops(int n) {
  std::forward_list<int> fl;
  for (int i = 0; i < n; ++i) fl.push_front(n - i);
  fl.sort([](int a, int b) { return a > b; });
  auto it = fl.before_begin();
  fl.insert_after(it, 42);
  fl.remove(3);
  int s = 0;
  for (int x : fl) s ^= x;
  return s;
}

void list_sort_desc(std::list<double> &l) {
  l.sort([](double a, double b) { return a > b; });
}
