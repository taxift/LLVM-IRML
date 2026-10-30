// Gaussian elimination with partial pivoting and LU decomposition on doubles.
#include <cstdio>
#include <cmath>
#include <vector>
#include <utility>

struct Matrix {
    int n;
    std::vector<double> a;
    explicit Matrix(int n_) : n(n_), a((size_t)n_ * n_, 0.0) {}
    double &operator()(int r, int c) { return a[(size_t)r * n + c]; }
    double operator()(int r, int c) const { return a[(size_t)r * n + c]; }
};

bool gauss_solve(Matrix m, std::vector<double> b, std::vector<double> &x) {
    int n = m.n;
    for (int k = 0; k < n; ++k) {
        int piv = k;
        for (int i = k + 1; i < n; ++i)
            if (std::fabs(m(i, k)) > std::fabs(m(piv, k))) piv = i;
        if (std::fabs(m(piv, k)) < 1e-12) return false;
        if (piv != k) {
            for (int j = 0; j < n; ++j) std::swap(m(k, j), m(piv, j));
            std::swap(b[k], b[piv]);
        }
        for (int i = k + 1; i < n; ++i) {
            double f = m(i, k) / m(k, k);
            double *ri = &m.a[(size_t)i * n];
            const double *rk = &m.a[(size_t)k * n];
            for (int j = k; j < n; ++j) ri[j] -= f * rk[j];
            b[i] -= f * b[k];
        }
    }
    x.assign(n, 0.0);
    for (int i = n - 1; i >= 0; --i) {
        double s = b[i];
        for (int j = i + 1; j < n; ++j) s -= m(i, j) * x[j];
        x[i] = s / m(i, i);
    }
    return true;
}

// Doolittle LU without pivoting (for diagonally dominant matrices); in place.
void lu_decompose(Matrix &m) {
    int n = m.n;
    for (int k = 0; k < n; ++k)
        for (int i = k + 1; i < n; ++i) {
            m(i, k) /= m(k, k);
            double l = m(i, k);
            double *ri = &m.a[(size_t)i * n];
            const double *rk = &m.a[(size_t)k * n];
            for (int j = k + 1; j < n; ++j) ri[j] -= l * rk[j];
        }
}

double lu_determinant(const Matrix &lu) {
    double d = 1.0;
    for (int i = 0; i < lu.n; ++i) d *= lu(i, i);
    return d;
}

double residual_norm(const Matrix &m, const std::vector<double> &x, const std::vector<double> &b) {
    double s = 0;
    for (int i = 0; i < m.n; ++i) {
        double r = -b[i];
        for (int j = 0; j < m.n; ++j) r += m(i, j) * x[j];
        s += r * r;
    }
    return std::sqrt(s);
}

int main() {
    const int n = 64;
    Matrix m(n);
    std::vector<double> b(n);
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) m(i, j) = 1.0 / (1.0 + i + j) + (i == j ? n : 0.0);
        b[i] = std::sin(0.1 * i);
    }
    std::vector<double> x;
    bool ok = gauss_solve(m, b, x);
    std::printf("solved=%d residual=%.3e x0=%.6f\n", ok, residual_norm(m, x, b), x[0]);
    Matrix lu = m;
    lu_decompose(lu);
    std::printf("log10|det| = %.6f\n", std::log10(std::fabs(lu_determinant(lu))));
    return 0;
}
