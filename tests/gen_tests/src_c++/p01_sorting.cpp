// Quicksort, mergesort and heapsort on int vectors.
#include <cstdio>
#include <cstdint>
#include <vector>
#include <utility>

void quicksort(int *a, long lo, long hi) {
    while (lo < hi) {
        int pivot = a[lo + (hi - lo) / 2];
        long i = lo, j = hi;
        while (i <= j) {
            while (a[i] < pivot) ++i;
            while (a[j] > pivot) --j;
            if (i <= j) { std::swap(a[i], a[j]); ++i; --j; }
        }
        if (j - lo < hi - i) { quicksort(a, lo, j); lo = i; }
        else { quicksort(a, i, hi); hi = j; }
    }
}

void merge_sort_rec(int *a, int *tmp, long n) {
    if (n < 2) return;
    long mid = n / 2;
    merge_sort_rec(a, tmp, mid);
    merge_sort_rec(a + mid, tmp, n - mid);
    long i = 0, j = mid, k = 0;
    while (i < mid && j < n) tmp[k++] = (a[j] < a[i]) ? a[j++] : a[i++];
    while (i < mid) tmp[k++] = a[i++];
    while (j < n) tmp[k++] = a[j++];
    for (long t = 0; t < n; ++t) a[t] = tmp[t];
}

void merge_sort(std::vector<int> &v) {
    std::vector<int> tmp(v.size());
    merge_sort_rec(v.data(), tmp.data(), (long)v.size());
}

static void sift_down(int *a, long start, long n) {
    long root = start;
    while (2 * root + 1 < n) {
        long child = 2 * root + 1;
        if (child + 1 < n && a[child] < a[child + 1]) ++child;
        if (a[root] >= a[child]) return;
        std::swap(a[root], a[child]);
        root = child;
    }
}

void heap_sort(int *a, long n) {
    for (long s = n / 2 - 1; s >= 0; --s) sift_down(a, s, n);
    for (long end = n - 1; end > 0; --end) {
        std::swap(a[0], a[end]);
        sift_down(a, 0, end);
    }
}

bool is_sorted_vec(const int *a, long n) {
    bool ok = true;
    for (long i = 1; i < n; ++i) ok &= a[i - 1] <= a[i];
    return ok;
}

std::vector<int> make_data(long n, uint32_t seed) {
    std::vector<int> v(n);
    for (long i = 0; i < n; ++i) {
        seed = seed * 1664525u + 1013904223u;
        v[i] = (int)(seed >> 8) % 100000;
    }
    return v;
}

int main() {
    const long n = 5000;
    std::vector<int> a = make_data(n, 1), b = make_data(n, 2), c = make_data(n, 3);
    quicksort(a.data(), 0, n - 1);
    merge_sort(b);
    heap_sort(c.data(), n);
    std::printf("quick=%d merge=%d heap=%d\n", is_sorted_vec(a.data(), n),
                is_sorted_vec(b.data(), n), is_sorted_vec(c.data(), n));
    std::printf("min=%d max=%d\n", a[0], a[n - 1]);
    return 0;
}
