#include <complex>
#include <vector>
void cmul(std::complex<float> *__restrict o, const std::complex<float> *a, const std::complex<float> *b, int n) {
  for (int i = 0; i < n; ++i) o[i] = a[i] * b[i];
}
std::complex<double> csum(const std::vector<std::complex<double>> &v) {
  std::complex<double> s{};
  for (auto &x : v) s += x;
  return s;
}
