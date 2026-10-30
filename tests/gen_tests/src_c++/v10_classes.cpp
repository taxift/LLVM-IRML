#include <memory>
#include <string>
#include <map>
#include <functional>
#include <stdexcept>
struct Shape { virtual ~Shape() = default; virtual double area() const = 0; };
struct Rect : Shape { double w, h; Rect(double w, double h) : w(w), h(h) {} double area() const override { return w * h; } };
std::unique_ptr<Shape> make(double w, double h) { if (w < 0) throw std::invalid_argument("neg"); return std::make_unique<Rect>(w, h); }
int count_words(const std::string &s) { int c = 0; bool in = false; for (char ch : s) { bool sp = ch == ' '; if (!sp && !in) ++c; in = !sp; } return c; }
int lookup(const std::map<std::string, int> &m, const std::string &k) { auto it = m.find(k); return it == m.end() ? -1 : it->second; }
int apply(const std::function<int(int)> &f, int x) { try { return f(x); } catch (...) { return 0; } }
