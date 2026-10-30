// std::atomic with different memory orders, fences, compare_exchange, fetch ops.
#include <atomic>

std::atomic<int> counter{0};
std::atomic<long> big{0};
std::atomic<bool> ready{false};
std::atomic<int *> head{nullptr};
int payload;

int inc_relaxed() { return counter.fetch_add(1, std::memory_order_relaxed); }
int inc_seqcst() { return ++counter; }
long sub_acqrel(long v) { return big.fetch_sub(v, std::memory_order_acq_rel); }
int or_release(int m) { return counter.fetch_or(m, std::memory_order_release); }
int and_xor(int m) { counter.fetch_and(m); return counter.fetch_xor(m, std::memory_order_consume); }

void publish(int v) {
  payload = v;
  ready.store(true, std::memory_order_release);
}
int consume() {
  while (!ready.load(std::memory_order_acquire)) {}
  return payload;
}

void fences(int v) {
  payload = v;
  std::atomic_thread_fence(std::memory_order_release);
  counter.store(1, std::memory_order_relaxed);
  std::atomic_signal_fence(std::memory_order_seq_cst);
  std::atomic_thread_fence(std::memory_order_seq_cst);
}

bool cas_strong(int expected, int desired) {
  return counter.compare_exchange_strong(expected, desired, std::memory_order_acq_rel,
                                         std::memory_order_acquire);
}

int atomic_max(int v) {
  int cur = counter.load(std::memory_order_relaxed);
  while (cur < v && !counter.compare_exchange_weak(cur, v, std::memory_order_release,
                                                   std::memory_order_relaxed)) {}
  return cur;
}

int *swap_head(int *p) { return head.exchange(p, std::memory_order_acq_rel); }

struct Pair16 { long a, b; };
std::atomic<Pair16> wide{};
Pair16 load_wide() { return wide.load(); }
bool lock_free_wide() { return wide.is_lock_free(); }
