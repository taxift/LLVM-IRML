// std::thread, std::mutex, std::lock_guard/unique_lock, std::condition_variable.
#include <thread>
#include <mutex>
#include <condition_variable>

struct Queue {
  int items[32];
  int head = 0, tail = 0;
  std::mutex m;
  std::condition_variable cv;

  void push(int v) {
    {
      std::lock_guard<std::mutex> lk(m);
      items[tail++ & 31] = v;
    }
    cv.notify_one();
  }
  int pop() {
    std::unique_lock<std::mutex> lk(m);
    cv.wait(lk, [this] { return head != tail; });
    return items[head++ & 31];
  }
};

int produce_consume(int n) {
  Queue q;
  std::thread producer([&q, n] {
    for (int i = 0; i < n; ++i) q.push(i);
  });
  int sum = 0;
  for (int i = 0; i < n; ++i) sum += q.pop();
  producer.join();
  return sum;
}

std::mutex g_m1, g_m2;
long g_shared = 0;

void transfer(long amount) {
  std::scoped_lock lk(g_m1, g_m2);
  g_shared += amount;
}

bool try_bump() {
  if (g_m1.try_lock()) {
    ++g_shared;
    g_m1.unlock();
    return true;
  }
  return false;
}

void run_parallel(long n) {
  std::thread a(transfer, n), b(transfer, -n / 2);
  a.join();
  b.join();
}

std::once_flag g_once;
int g_inited = 0;
void init_once() { std::call_once(g_once, [] { g_inited = 1; }); }
unsigned hw_threads() { return std::thread::hardware_concurrency(); }
