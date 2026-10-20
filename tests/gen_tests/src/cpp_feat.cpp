#include <cstddef>
#include <new>
#include <typeinfo>
#include <exception>
#include <stdexcept>
#include <utility>
#include <initializer_list>
#include <atomic>
struct Base { virtual ~Base() {} virtual int f() = 0; int b = 1; };
struct D1 : Base { int f() override { return 1; } };
struct D2 : virtual Base { int f() override { return 2; } };
struct D3 : D2, virtual Base { int f() override { return 3; } };
template <typename T, int N> struct Arr { T d[N]; T sum() const { T s{}; for (auto &x : d) s += x; return s; } };
template struct Arr<double, 4>;
int poly(Base &b) { return b.f() + (dynamic_cast<D1*>(&b) ? 10 : 0); }
const char *tn(Base &b) { return typeid(b).name(); }
int thrower(int x) { if (x) throw std::runtime_error("x"); return 0; }
int catcher(int x) { try { return thrower(x); } catch (const std::exception &e) { return 1; } catch (...) { return 2; } }
struct RAII { int *p; RAII(int *q) : p(q) { ++*p; } ~RAII() { --*p; } };
int raii(int *c, int x) { RAII r(c); RAII r2(c); return thrower(x); }
int nx(int x) noexcept { return thrower(x); }
auto lam(int k) { return [k](int y) mutable { k += y; return k; }; }
int uselam() { auto f = lam(3); return f(4) + f(5); }
struct Pt { int x, y; constexpr Pt operator+(Pt o) const { return {x+o.x, y+o.y}; } auto operator<=>(const Pt&) const = default; };
bool cmp3(Pt a, Pt b) { return a < b; }
std::atomic<long> gat;
long atomics() { gat.fetch_add(2, std::memory_order_relaxed); long e = 0; gat.compare_exchange_strong(e, 9); return gat.exchange(1); }
void *placement(void *buf) { return new (buf) D1(); }
int *newarr(std::size_t n) { int *p = new int[n](); delete[] p; return new int(3); }
template <typename... Ts> int count(Ts... ts) { return (0 + ... + ts); }
int usecount() { return count(1,2,3,4); }
namespace ns { inline namespace v1 { int g = 7; } }
thread_local Pt tlp{1,2};
static Pt sp = Pt{1,2} + Pt{3,4};
struct Init { Init() { ns::g++; } } init_obj;
int (Base::*pmf)() = &Base::f;
int callpmf(Base *b) { return (b->*pmf)(); }
int Base::*pmd = &Base::b;
union UU { int i; float f; UU() : i(0) {} };
int ilist(std::initializer_list<int> l) { int s = 0; for (int x : l) s += x; return s; }
int useilist() { return ilist({1,2,3}); }
[[gnu::weak]] void weakfn() {}
int coerce(Pt p) { return p.x; }
__int128 big(__int128 a) { return a * a; }
