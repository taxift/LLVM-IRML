// Iterative radix-2 FFT with std::complex<double>, inverse FFT, and convolution.
#include <cstdio>
#include <cmath>
#include <complex>
#include <vector>
#include <utility>

using cd = std::complex<double>;

void bit_reverse(std::vector<cd> &a) {
    size_t n = a.size();
    for (size_t i = 1, j = 0; i < n; ++i) {
        size_t bit = n >> 1;
        for (; j & bit; bit >>= 1) j ^= bit;
        j ^= bit;
        if (i < j) std::swap(a[i], a[j]);
    }
}

void fft(std::vector<cd> &a, bool invert) {
    size_t n = a.size();
    bit_reverse(a);
    const double pi = 3.14159265358979323846;
    for (size_t len = 2; len <= n; len <<= 1) {
        double ang = 2 * pi / (double)len * (invert ? -1 : 1);
        cd wlen(std::cos(ang), std::sin(ang));
        for (size_t i = 0; i < n; i += len) {
            cd w(1);
            for (size_t j = 0; j < len / 2; ++j) {
                cd u = a[i + j], v = a[i + j + len / 2] * w;
                a[i + j] = u + v;
                a[i + j + len / 2] = u - v;
                w *= wlen;
            }
        }
    }
    if (invert)
        for (cd &x : a) x /= (double)n;
}

std::vector<long long> convolve(const std::vector<int> &x, const std::vector<int> &y) {
    size_t n = 1;
    while (n < x.size() + y.size()) n <<= 1;
    std::vector<cd> fa(x.begin(), x.end()), fb(y.begin(), y.end());
    fa.resize(n);
    fb.resize(n);
    fft(fa, false);
    fft(fb, false);
    for (size_t i = 0; i < n; ++i) fa[i] *= fb[i];
    fft(fa, true);
    std::vector<long long> r(x.size() + y.size() - 1);
    for (size_t i = 0; i < r.size(); ++i) r[i] = std::llround(fa[i].real());
    return r;
}

double power_spectrum_peak(const std::vector<double> &signal, size_t &peak_bin) {
    std::vector<cd> a(signal.begin(), signal.end());
    fft(a, false);
    double best = 0;
    peak_bin = 0;
    for (size_t k = 1; k < a.size() / 2; ++k) {
        double p = std::norm(a[k]);
        if (p > best) { best = p; peak_bin = k; }
    }
    return best;
}

int main() {
    std::vector<int> x{1, 2, 3, 4, 5}, y{6, 7, 8};
    std::vector<long long> c = convolve(x, y);
    for (long long v : c) std::printf("%lld ", v);
    std::printf("\n");
    const size_t N = 1024;
    std::vector<double> sig(N);
    for (size_t i = 0; i < N; ++i)
        sig[i] = std::sin(2 * 3.14159265358979 * 37 * i / N) + 0.3 * std::cos(2 * 3.14159265358979 * 101 * i / N);
    size_t bin;
    double p = power_spectrum_peak(sig, bin);
    std::printf("peak bin=%zu power=%.1f\n", bin, p);
    return 0;
}
