// KMP and Boyer-Moore-Horspool substring search.
#include <cstdio>
#include <cstddef>
#include <string>
#include <vector>

std::vector<int> kmp_failure(const std::string &pat) {
    std::vector<int> fail(pat.size(), 0);
    int k = 0;
    for (size_t i = 1; i < pat.size(); ++i) {
        while (k > 0 && pat[i] != pat[k]) k = fail[k - 1];
        if (pat[i] == pat[k]) ++k;
        fail[i] = k;
    }
    return fail;
}

std::vector<size_t> kmp_search(const std::string &text, const std::string &pat) {
    std::vector<size_t> hits;
    if (pat.empty()) return hits;
    std::vector<int> fail = kmp_failure(pat);
    int k = 0;
    for (size_t i = 0; i < text.size(); ++i) {
        while (k > 0 && text[i] != pat[k]) k = fail[k - 1];
        if (text[i] == pat[k]) ++k;
        if (k == (int)pat.size()) {
            hits.push_back(i + 1 - pat.size());
            k = fail[k - 1];
        }
    }
    return hits;
}

size_t horspool_count(const std::string &text, const std::string &pat) {
    size_t m = pat.size(), n = text.size();
    if (m == 0 || m > n) return 0;
    size_t shift[256];
    for (size_t &s : shift) s = m;
    for (size_t i = 0; i + 1 < m; ++i) shift[(unsigned char)pat[i]] = m - 1 - i;
    size_t count = 0, pos = 0;
    while (pos + m <= n) {
        size_t j = m;
        while (j > 0 && text[pos + j - 1] == pat[j - 1]) --j;
        if (j == 0) ++count;
        pos += shift[(unsigned char)text[pos + m - 1]];
    }
    return count;
}

size_t naive_count(const std::string &text, const std::string &pat) {
    size_t c = 0;
    for (size_t i = 0; i + pat.size() <= text.size(); ++i)
        if (text.compare(i, pat.size(), pat) == 0) ++c;
    return c;
}

std::string make_text(size_t n) {
    std::string s(n, 'a');
    unsigned x = 7;
    for (size_t i = 0; i < n; ++i) {
        x = x * 1103515245u + 12345u;
        s[i] = "abc"[(x >> 16) % 3];
    }
    return s;
}

int main() {
    std::string text = make_text(20000);
    const char *pats[] = {"abc", "aab", "cabca", "abcabcab", "ccccc"};
    for (const char *p : pats) {
        std::string pat(p);
        std::vector<size_t> hits = kmp_search(text, pat);
        std::printf("%-9s kmp=%zu horspool=%zu naive=%zu first=%zu\n", p, hits.size(),
                    horspool_count(text, pat), naive_count(text, pat),
                    hits.empty() ? (size_t)0 : hits[0]);
    }
    return 0;
}
