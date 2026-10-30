// Union-find with path compression and union by rank; Kruskal MST.
#include <cstdio>
#include <cstdint>
#include <vector>
#include <algorithm>
#include <numeric>

class DisjointSet {
public:
    explicit DisjointSet(int n) : parent_(n), rank_(n, 0), size_(n, 1), sets_(n) {
        std::iota(parent_.begin(), parent_.end(), 0);
    }
    int find(int x) {
        while (parent_[x] != x) {
            parent_[x] = parent_[parent_[x]];
            x = parent_[x];
        }
        return x;
    }
    bool unite(int a, int b) {
        a = find(a);
        b = find(b);
        if (a == b) return false;
        if (rank_[a] < rank_[b]) std::swap(a, b);
        parent_[b] = a;
        size_[a] += size_[b];
        if (rank_[a] == rank_[b]) ++rank_[a];
        --sets_;
        return true;
    }
    int set_size(int x) { return size_[find(x)]; }
    int sets() const { return sets_; }
private:
    std::vector<int> parent_, rank_, size_;
    int sets_;
};

struct WEdge { int u, v; int w; };

long long kruskal(int n, std::vector<WEdge> edges, int &used) {
    std::sort(edges.begin(), edges.end(), [](const WEdge &a, const WEdge &b) { return a.w < b.w; });
    DisjointSet ds(n);
    long long total = 0;
    used = 0;
    for (const WEdge &e : edges)
        if (ds.unite(e.u, e.v)) { total += e.w; ++used; }
    return total;
}

std::vector<WEdge> random_edges(int n, int m, uint32_t seed) {
    std::vector<WEdge> es;
    es.reserve(m);
    for (int i = 0; i < m; ++i) {
        seed ^= seed << 13; seed ^= seed >> 17; seed ^= seed << 5;
        int u = seed % n;
        seed ^= seed << 13; seed ^= seed >> 17; seed ^= seed << 5;
        int v = seed % n;
        es.push_back({u, v, (int)(seed >> 20) % 1000 + 1});
    }
    return es;
}

int main() {
    const int n = 500;
    std::vector<WEdge> es = random_edges(n, 3000, 2463534242u);
    int used = 0;
    long long w = kruskal(n, es, used);
    DisjointSet ds(n);
    for (const WEdge &e : es) ds.unite(e.u, e.v);
    std::printf("mst weight=%lld edges=%d sets=%d size0=%d\n", w, used, ds.sets(), ds.set_size(0));
    return 0;
}
