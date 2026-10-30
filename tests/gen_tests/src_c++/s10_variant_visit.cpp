#include <variant>
#include <string>
#include <vector>
#include <type_traits>

using Value = std::variant<int, double, std::string>;

template <class... Ts> struct overloaded : Ts... { using Ts::operator()...; };
template <class... Ts> overloaded(Ts...) -> overloaded<Ts...>;

double variant_numeric(const Value &v) {
  return std::visit(overloaded{
      [](int i) { return static_cast<double>(i); },
      [](double d) { return d; },
      [](const std::string &s) { return static_cast<double>(s.size()); }}, v);
}

double variant_sum(const std::vector<Value> &vals) {
  double s = 0;
  for (const auto &v : vals) s += variant_numeric(v);
  return s;
}

int variant_index_count(const std::vector<Value> &vals) {
  int c = 0;
  for (const auto &v : vals) if (std::holds_alternative<std::string>(v)) ++c;
  return c;
}

int variant_get_if(Value &v) {
  if (auto *p = std::get_if<int>(&v)) { *p += 1; return *p; }
  v = 0;
  return static_cast<int>(v.index());
}

struct Circle { double r; };
struct Rect { double w, h; };
using Shape = std::variant<Circle, Rect>;

double variant_area(const Shape &s) {
  return std::visit([](const auto &x) -> double {
    if constexpr (std::is_same_v<std::decay_t<decltype(x)>, Circle>) return 3.14159 * x.r * x.r;
    else return x.w * x.h;
  }, s);
}
