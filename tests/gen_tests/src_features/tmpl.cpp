template <int N, typename T> struct Box { T v[N]; static constexpr int n = N; };
Box<3, double> b3; Box<5, char> b5;
enum class E : short { A = 1, B = 2 };
template <E e> int f() { return (int)e; }
int g() { return f<E::B>() + f<E::A>(); }
struct Exc { virtual ~Exc(); };
void thrower() noexcept(false);
int filt() { try { thrower(); } catch (Exc &) { return 1; } catch (int) { return 2; } return 0; }
