// Floating-point reductions: strict vs. reassociable (pragma), min/max, product.
#include <cmath>
#include <algorithm>

float n04_sum_strict(const float *a, int n) {
  float s = 0.0f;
  for (int i = 0; i < n; ++i) s += a[i];  // in-order FP reduction
  return s;
}

float n04_sum_pragma(const float *a, int n) {
  float s = 0.0f;
#pragma clang loop vectorize(enable)
  for (int i = 0; i < n; ++i) s += a[i];
  return s;
}

double n04_prod_fast(const double *a, int n) {
#pragma clang fp reassociate(on)
  double p = 1.0;
  for (int i = 0; i < n; ++i) p *= a[i];
  return p;
}

float n04_max_f(const float *a, int n) {
  float m = -INFINITY;
  for (int i = 0; i < n; ++i) m = std::fmax(m, a[i]);
  return m;
}

double n04_min_d(const double *a, int n) {
  double m = INFINITY;
  for (int i = 0; i < n; ++i) m = a[i] < m ? a[i] : m;
  return m;
}

double n04_sumsq_fast(const float *a, int n) {
#pragma clang fp reassociate(on) contract(fast)
  double s = 0.0;
  for (int i = 0; i < n; ++i) s += double(a[i]) * double(a[i]);
  return s;
}
