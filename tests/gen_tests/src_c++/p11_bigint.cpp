// Big-integer addition and multiplication on base-10 digit vectors (little endian).
#include <cstdio>
#include <cstdint>
#include <string>
#include <vector>
#include <algorithm>

using BigNum = std::vector<uint8_t>;

BigNum from_string(const std::string &s) {
    BigNum d;
    for (auto it = s.rbegin(); it != s.rend(); ++it) d.push_back((uint8_t)(*it - '0'));
    return d;
}

std::string to_string(const BigNum &d) {
    std::string s;
    for (auto it = d.rbegin(); it != d.rend(); ++it) s.push_back((char)('0' + *it));
    return s.empty() ? "0" : s;
}

void trim(BigNum &d) {
    while (d.size() > 1 && d.back() == 0) d.pop_back();
}

BigNum add(const BigNum &a, const BigNum &b) {
    size_t n = std::max(a.size(), b.size());
    BigNum r(n + 1, 0);
    unsigned carry = 0;
    for (size_t i = 0; i < n; ++i) {
        unsigned s = carry + (i < a.size() ? a[i] : 0) + (i < b.size() ? b[i] : 0);
        r[i] = (uint8_t)(s % 10);
        carry = s / 10;
    }
    r[n] = (uint8_t)carry;
    trim(r);
    return r;
}

BigNum multiply(const BigNum &a, const BigNum &b) {
    std::vector<uint32_t> acc(a.size() + b.size(), 0);
    for (size_t i = 0; i < a.size(); ++i)
        for (size_t j = 0; j < b.size(); ++j) acc[i + j] += (uint32_t)a[i] * b[j];
    BigNum r(acc.size(), 0);
    uint64_t carry = 0;
    for (size_t k = 0; k < acc.size(); ++k) {
        uint64_t v = acc[k] + carry;
        r[k] = (uint8_t)(v % 10);
        carry = v / 10;
    }
    while (carry) { r.push_back((uint8_t)(carry % 10)); carry /= 10; }
    trim(r);
    return r;
}

BigNum factorial(unsigned n) {
    BigNum r = from_string("1");
    for (unsigned k = 2; k <= n; ++k) r = multiply(r, from_string(std::to_string(k)));
    return r;
}

BigNum fibonacci(unsigned n) {
    BigNum a = from_string("0"), b = from_string("1");
    for (unsigned i = 0; i < n; ++i) { BigNum c = add(a, b); a = std::move(b); b = std::move(c); }
    return a;
}

unsigned digit_sum(const BigNum &d) {
    unsigned s = 0;
    for (uint8_t x : d) s += x;
    return s;
}

int main() {
    BigNum f = factorial(100);
    std::printf("100! has %zu digits, digit sum %u\n", f.size(), digit_sum(f));
    BigNum fib = fibonacci(300);
    std::printf("fib(300) = %s\n", to_string(fib).c_str());
    BigNum p = multiply(from_string("123456789012345678901234567890"), from_string("987654321098765432109876543210"));
    std::printf("product = %s\n", to_string(p).c_str());
    return 0;
}
