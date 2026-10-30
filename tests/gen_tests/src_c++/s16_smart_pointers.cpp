#include <memory>
#include <cstdio>
#include <vector>

struct Node {
  int value;
  std::shared_ptr<Node> next;
  std::weak_ptr<Node> prev;
  explicit Node(int v) : value(v) {}
};

int smart_linked_sum(int n) {
  std::shared_ptr<Node> head = std::make_shared<Node>(0), cur = head;
  for (int i = 1; i < n; ++i) {
    auto nx = std::make_shared<Node>(i);
    nx->prev = cur;
    cur->next = nx;
    cur = nx;
  }
  int s = 0;
  for (auto p = cur; p; p = p->prev.lock()) s += p->value;
  return s;
}

long smart_use_count() {
  auto a = std::make_shared<int>(5);
  std::weak_ptr<int> w = a;
  long c1 = a.use_count();
  { auto b = a; c1 += a.use_count(); }
  a.reset();
  return c1 + (w.expired() ? 100 : 0);
}

struct FileCloser { void operator()(std::FILE *f) const noexcept { if (f) std::fclose(f); } };

bool smart_file_deleter(const char *path) {
  std::unique_ptr<std::FILE, FileCloser> f(std::fopen(path, "r"));
  return static_cast<bool>(f);
}

int smart_unique_array(int n) {
  auto arr = std::make_unique<int[]>(static_cast<std::size_t>(n));
  for (int i = 0; i < n; ++i) arr[i] = i * i;
  int s = 0;
  for (int i = 0; i < n; ++i) s += arr[i];
  return s;
}

int smart_shared_lambda_deleter(int *counter) {
  {
    std::shared_ptr<int> p(new int(7), [counter](int *q) { ++*counter; delete q; });
    std::vector<std::shared_ptr<int>> copies(3, p);
  }
  return *counter;
}
