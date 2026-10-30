// Ring buffer template, run-length encoding, and modular matrix exponentiation.
#include <cstdio>
#include <cstdint>
#include <cstddef>
#include <string>
#include <vector>
#include <utility>

template <typename T, size_t N>
class RingBuffer {
public:
    bool push(const T &v) {
        if (count_ == N) return false;
        buf_[(head_ + count_) % N] = v;
        ++count_;
        return true;
    }
    bool pop(T &out) {
        if (count_ == 0) return false;
        out = buf_[head_];
        head_ = (head_ + 1) % N;
        --count_;
        return true;
    }
    size_t size() const { return count_; }
private:
    T buf_[N] = {};
    size_t head_ = 0, count_ = 0;
};

std::vector<std::pair<char, uint32_t>> rle_encode(const std::string &s) {
    std::vector<std::pair<char, uint32_t>> runs;
    for (char c : s) {
        if (!runs.empty() && runs.back().first == c) ++runs.back().second;
        else runs.push_back({c, 1});
    }
    return runs;
}

std::string rle_decode(const std::vector<std::pair<char, uint32_t>> &runs) {
    std::string out;
    for (const auto &r : runs) out.append(r.second, r.first);
    return out;
}

using Mat2 = std::vector<uint64_t>;  // k x k row-major

Mat2 mat_mul(const Mat2 &a, const Mat2 &b, size_t k, uint64_t mod) {
    Mat2 c(k * k, 0);
    for (size_t i = 0; i < k; ++i)
        for (size_t l = 0; l < k; ++l) {
            uint64_t ail = a[i * k + l];
            for (size_t j = 0; j < k; ++j) c[i * k + j] = (c[i * k + j] + ail * b[l * k + j]) % mod;
        }
    return c;
}

Mat2 mat_pow(Mat2 base, uint64_t e, size_t k, uint64_t mod) {
    Mat2 r(k * k, 0);
    for (size_t i = 0; i < k; ++i) r[i * k + i] = 1;
    while (e) {
        if (e & 1) r = mat_mul(r, base, k, mod);
        base = mat_mul(base, base, k, mod);
        e >>= 1;
    }
    return r;
}

uint64_t fib_mod(uint64_t n, uint64_t mod) {
    Mat2 m{1, 1, 1, 0};
    return mat_pow(m, n, 2, mod)[1];
}

int main() {
    RingBuffer<int, 8> rb;
    long sum = 0;
    for (int i = 0; i < 100; ++i) {
        if (!rb.push(i)) { int v; rb.pop(v); sum += v; rb.push(i); }
    }
    std::printf("ring size=%zu drained sum=%ld\n", rb.size(), sum);

    std::string s = "aaaabbbccddddddeffffffffg";
    auto runs = rle_encode(s);
    std::printf("runs=%zu roundtrip=%d\n", runs.size(), rle_decode(runs) == s);

    std::printf("fib(10^18) mod 1e9+7 = %llu\n", (unsigned long long)fib_mod(1000000000000000000ull, 1000000007ull));
    Mat2 t{0, 1, 0, 0, 0, 1, 1, 1, 1};  // tribonacci
    std::printf("trib(50) mod 1e9+7 = %llu\n", (unsigned long long)mat_pow(t, 50, 3, 1000000007ull)[2]);
    return 0;
}
