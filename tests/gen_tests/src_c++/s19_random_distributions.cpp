#include <random>
#include <vector>
#include <cstdint>
#include <algorithm>

double rnd_uniform_mean(unsigned seed, int n) {
  std::mt19937 eng(seed);
  std::uniform_real_distribution<double> dist(0.0, 1.0);
  double s = 0;
  for (int i = 0; i < n; ++i) s += dist(eng);
  return n ? s / n : 0.0;
}

int rnd_dice_histogram(unsigned seed, int n, int *hist6) {
  std::minstd_rand eng(seed);
  std::uniform_int_distribution<int> die(1, 6);
  int maxc = 0;
  for (int i = 0; i < n; ++i) {
    int c = ++hist6[die(eng) - 1];
    if (c > maxc) maxc = c;
  }
  return maxc;
}

double rnd_normal_sample(std::uint64_t seed, int n) {
  std::mt19937_64 eng(seed);
  std::normal_distribution<double> nd(5.0, 2.0);
  double s = 0;
  for (int i = 0; i < n; ++i) s += nd(eng);
  return s;
}

int rnd_bernoulli_count(unsigned seed, int n, double p) {
  std::ranlux24_base eng(seed);
  std::bernoulli_distribution b(p);
  int c = 0;
  for (int i = 0; i < n; ++i) c += b(eng);
  return c;
}

void rnd_shuffle(std::vector<int> &v, unsigned seed) {
  std::mt19937 eng(seed);
  std::shuffle(v.begin(), v.end(), eng);
}

int rnd_discrete(unsigned seed) {
  std::mt19937 eng(seed);
  std::discrete_distribution<int> d({1.0, 2.0, 3.0, 4.0});
  return d(eng);
}
