#include <optional>
#include <string>

std::optional<int> opt_parse_digit(char c) {
  if (c >= '0' && c <= '9') return c - '0';
  return std::nullopt;
}

int opt_sum_digits(const char *s) {
  int total = 0;
  for (; *s; ++s)
    total += opt_parse_digit(*s).value_or(0);
  return total;
}

std::optional<double> opt_safe_div(double a, double b) {
  if (b == 0.0) return {};
  return a / b;
}

double opt_chain(double a, double b, double c) {
  auto r = opt_safe_div(a, b);
  if (!r) return -1.0;
  auto r2 = opt_safe_div(*r, c);
  return r2.has_value() ? r2.value() : -2.0;
}

std::size_t opt_string_len(const std::optional<std::string> &s) {
  return s ? s->size() : 0;
}

int opt_emplace_reset(int x) {
  std::optional<std::string> o;
  o.emplace(static_cast<std::size_t>(x & 15), 'a');
  int len = static_cast<int>(o->size());
  o.reset();
  return len + (o.has_value() ? 100 : 0);
}
