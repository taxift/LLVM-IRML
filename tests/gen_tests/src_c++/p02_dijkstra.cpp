// Dijkstra shortest paths using std::priority_queue on an adjacency list.
#include <cstdio>
#include <cstdint>
#include <vector>
#include <queue>
#include <limits>
#include <functional>
#include <utility>

struct Edge { int to; int64_t w; };
using Graph = std::vector<std::vector<Edge>>;

void add_edge(Graph &g, int u, int v, int64_t w) {
    g[u].push_back({v, w});
    g[v].push_back({u, w});
}

std::vector<int64_t> dijkstra(const Graph &g, int src, std::vector<int> &parent) {
    const int64_t INF = std::numeric_limits<int64_t>::max();
    std::vector<int64_t> dist(g.size(), INF);
    parent.assign(g.size(), -1);
    using Item = std::pair<int64_t, int>;
    std::priority_queue<Item, std::vector<Item>, std::greater<Item>> pq;
    dist[src] = 0;
    pq.push({0, src});
    while (!pq.empty()) {
        auto [d, u] = pq.top();
        pq.pop();
        if (d != dist[u]) continue;
        for (const Edge &e : g[u]) {
            int64_t nd = d + e.w;
            if (nd < dist[e.to]) {
                dist[e.to] = nd;
                parent[e.to] = u;
                pq.push({nd, e.to});
            }
        }
    }
    return dist;
}

int path_length(const std::vector<int> &parent, int target) {
    int len = 0;
    for (int v = target; v != -1; v = parent[v]) ++len;
    return len;
}

int64_t sum_reachable(const std::vector<int64_t> &dist) {
    int64_t s = 0;
    for (int64_t d : dist)
        if (d != std::numeric_limits<int64_t>::max()) s += d;
    return s;
}

Graph make_grid_graph(int w, int h) {
    Graph g(w * h);
    uint32_t seed = 12345;
    for (int y = 0; y < h; ++y)
        for (int x = 0; x < w; ++x) {
            int id = y * w + x;
            seed = seed * 1103515245u + 12345u;
            if (x + 1 < w) add_edge(g, id, id + 1, 1 + (seed >> 16) % 9);
            seed = seed * 1103515245u + 12345u;
            if (y + 1 < h) add_edge(g, id, id + w, 1 + (seed >> 16) % 9);
        }
    return g;
}

int main() {
    Graph g = make_grid_graph(40, 30);
    std::vector<int> parent;
    std::vector<int64_t> dist = dijkstra(g, 0, parent);
    int target = (int)g.size() - 1;
    std::printf("dist to %d = %lld, hops = %d\n", target, (long long)dist[target],
                path_length(parent, target));
    std::printf("sum = %lld\n", (long long)sum_reachable(dist));
    return 0;
}
