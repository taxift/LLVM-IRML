#include <regex>
#include <any>
#include <string>
#include <vector>
#include <typeinfo>

bool rx_is_email(const std::string &s) {
  static const std::regex re(R"([A-Za-z0-9._]+@[A-Za-z0-9]+\.[a-z]{2,})");
  return std::regex_match(s, re);
}

int rx_sum_numbers(const std::string &s) {
  static const std::regex num(R"(\d+)");
  int total = 0;
  for (std::sregex_iterator it(s.begin(), s.end(), num), end; it != end; ++it)
    total += std::stoi(it->str());
  return total;
}

std::string rx_replace(const std::string &s) {
  return std::regex_replace(s, std::regex("a+"), "A");
}

double any_numeric(const std::any &a) {
  if (a.type() == typeid(int)) return std::any_cast<int>(a);
  if (auto p = std::any_cast<double>(&a)) return *p;
  if (a.type() == typeid(std::string)) return static_cast<double>(std::any_cast<const std::string &>(a).size());
  return 0.0;
}

double any_sum(const std::vector<std::any> &vals) {
  double s = 0;
  for (const auto &a : vals) s += any_numeric(a);
  return s;
}

bool any_reset(std::any &a) {
  a = std::string("hello");
  a.reset();
  return a.has_value();
}
