#include <bitset>
#include <string>
#include <cstddef>

std::size_t bitset_sieve_count(int n) {
  std::bitset<4096> composite;
  if (n > 4096) n = 4096;
  for (int i = 2; i * i < n; ++i)
    if (!composite[static_cast<std::size_t>(i)])
      for (int j = i * i; j < n; j += i) composite.set(static_cast<std::size_t>(j));
  std::size_t primes = 0;
  for (int i = 2; i < n; ++i) primes += !composite.test(static_cast<std::size_t>(i));
  return primes;
}

std::size_t bitset_popcount(unsigned long long x) {
  return std::bitset<64>(x).count();
}

unsigned long bitset_logic(unsigned long a, unsigned long b) {
  std::bitset<32> x(a), y(b);
  auto r = (x & y) | (x ^ y) << 3;
  r.flip(0);
  return r.to_ulong();
}

std::string bitset_to_string(unsigned v) {
  return std::bitset<16>(v).to_string();
}

bool bitset_from_string(const std::string &s) {
  std::bitset<16> b(s);
  return b.any() && !b.all();
}

std::size_t bitset_shift_count(unsigned v, int s) {
  std::bitset<128> b(v);
  b <<= static_cast<std::size_t>(s);
  return b.count() + (b.none() ? 1 : 0);
}
