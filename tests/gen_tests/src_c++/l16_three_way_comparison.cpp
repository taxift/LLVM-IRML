// C++20 three-way comparison (<=>): defaulted, custom, strong/weak/partial ordering.
#include <compare>

struct Version {
  int major, minor, patch;
  auto operator<=>(const Version &) const = default;
};

struct CaseInsensitiveChar {
  char c;
  std::weak_ordering operator<=>(const CaseInsensitiveChar &o) const {
    char a = (c >= 'A' && c <= 'Z') ? c + 32 : c;
    char b = (o.c >= 'A' && o.c <= 'Z') ? o.c + 32 : o.c;
    return a <=> b;
  }
  bool operator==(const CaseInsensitiveChar &o) const { return (*this <=> o) == 0; }
};

struct Measurement {
  double v;
  std::partial_ordering operator<=>(const Measurement &o) const { return v <=> o.v; }
  bool operator==(const Measurement &) const = default;
};

int cmp_versions(const Version &a, const Version &b) {
  auto r = a <=> b;
  return r < 0 ? -1 : r > 0 ? 1 : 0;
}
bool version_less(const Version &a, const Version &b) { return a < b; }
bool version_eq(const Version &a, const Version &b) { return a == b; }
bool ci_less(char a, char b) { return CaseInsensitiveChar{a} < CaseInsensitiveChar{b}; }
bool ci_eq(char a, char b) { return CaseInsensitiveChar{a} == CaseInsensitiveChar{b}; }
int partial_cmp(double a, double b) {
  auto r = Measurement{a} <=> Measurement{b};
  if (r == std::partial_ordering::unordered) return 2;
  return r < 0 ? -1 : (r > 0 ? 1 : 0);
}
std::strong_ordering int_cmp(int a, int b) { return a <=> b; }
int count_sorted(const Version *v, int n) {
  int c = 0;
  for (int i = 0; i + 1 < n; ++i) c += (v[i] <= v[i + 1]);
  return c;
}
