#include <coroutine>
struct Task { struct promise_type { int v; Task get_return_object() { return Task{std::coroutine_handle<promise_type>::from_promise(*this)}; } std::suspend_always initial_suspend() noexcept { return {}; } std::suspend_always final_suspend() noexcept { return {}; } void return_value(int x) { v = x; } void unhandled_exception() {} std::suspend_always yield_value(int x) { v = x; return {}; } }; std::coroutine_handle<promise_type> h; };
Task gen(int n) { for (int i = 0; i < n; i++) co_yield i; co_return n; }
int drive() { auto t = gen(3); int s = 0; while (!t.h.done()) { t.h.resume(); s += t.h.promise().v; } t.h.destroy(); return s; }
