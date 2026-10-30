// Sieve of Eratosthenes, segmented sieve, and prime-counting helpers.
#include <cstdio>
#include <cstdint>
#include <vector>
#include <cmath>

std::vector<uint8_t> sieve(uint32_t limit) {
    std::vector<uint8_t> is_prime(limit + 1, 1);
    is_prime[0] = 0;
    if (limit >= 1) is_prime[1] = 0;
    for (uint32_t p = 2; (uint64_t)p * p <= limit; ++p)
        if (is_prime[p])
            for (uint32_t m = p * p; m <= limit; m += p) is_prime[m] = 0;
    return is_prime;
}

std::vector<uint32_t> primes_upto(uint32_t limit) {
    std::vector<uint8_t> s = sieve(limit);
    std::vector<uint32_t> out;
    for (uint32_t i = 2; i <= limit; ++i)
        if (s[i]) out.push_back(i);
    return out;
}

uint32_t count_flags(const uint8_t *flags, size_t n) {
    uint32_t c = 0;
    for (size_t i = 0; i < n; ++i) c += flags[i];
    return c;
}

uint64_t segmented_count(uint64_t lo, uint64_t hi) {
    uint32_t root = (uint32_t)std::sqrt((double)hi) + 1;
    std::vector<uint32_t> base = primes_upto(root);
    std::vector<uint8_t> seg(hi - lo, 1);
    for (uint32_t p : base) {
        uint64_t start = (lo + p - 1) / p * p;
        if (start < (uint64_t)p * p) start = (uint64_t)p * p;
        for (uint64_t m = start; m < hi; m += p) seg[m - lo] = 0;
    }
    if (lo <= 1) for (uint64_t v = lo; v < 2 && v < hi; ++v) seg[v - lo] = 0;
    return count_flags(seg.data(), seg.size());
}

int twin_primes(const std::vector<uint32_t> &ps) {
    int c = 0;
    for (size_t i = 1; i < ps.size(); ++i) c += (ps[i] - ps[i - 1] == 2);
    return c;
}

int main() {
    const uint32_t N = 1000000;
    std::vector<uint8_t> s = sieve(N);
    std::vector<uint32_t> ps = primes_upto(N);
    std::printf("pi(%u) = %u (list %zu), twins=%d, largest=%u\n", N, count_flags(s.data(), s.size()),
                ps.size(), twin_primes(ps), ps.back());
    std::printf("primes in [1e9, 1e9+1e6) = %llu\n",
                (unsigned long long)segmented_count(1000000000ull, 1001000000ull));
    return 0;
}
