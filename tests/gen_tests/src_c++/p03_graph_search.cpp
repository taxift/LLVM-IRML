// BFS and iterative DFS on adjacency lists; connected components and topological order.
#include <cstdio>
#include <cstdint>
#include <vector>
#include <queue>
#include <stack>

using AdjList = std::vector<std::vector<int>>;

std::vector<int> bfs_levels(const AdjList &g, int src) {
    std::vector<int> level(g.size(), -1);
    std::queue<int> q;
    level[src] = 0;
    q.push(src);
    while (!q.empty()) {
        int u = q.front();
        q.pop();
        for (int v : g[u])
            if (level[v] < 0) { level[v] = level[u] + 1; q.push(v); }
    }
    return level;
}

int count_components(const AdjList &g) {
    std::vector<char> seen(g.size(), 0);
    int comps = 0;
    std::stack<int> st;
    for (size_t s = 0; s < g.size(); ++s) {
        if (seen[s]) continue;
        ++comps;
        st.push((int)s);
        seen[s] = 1;
        while (!st.empty()) {
            int u = st.top();
            st.pop();
            for (int v : g[u])
                if (!seen[v]) { seen[v] = 1; st.push(v); }
        }
    }
    return comps;
}

bool topo_sort(const AdjList &dag, std::vector<int> &order) {
    std::vector<int> indeg(dag.size(), 0);
    for (const auto &adj : dag)
        for (int v : adj) ++indeg[v];
    std::queue<int> q;
    for (size_t i = 0; i < dag.size(); ++i)
        if (indeg[i] == 0) q.push((int)i);
    order.clear();
    while (!q.empty()) {
        int u = q.front();
        q.pop();
        order.push_back(u);
        for (int v : dag[u])
            if (--indeg[v] == 0) q.push(v);
    }
    return order.size() == dag.size();
}

int max_level(const std::vector<int> &lv) {
    int m = -1;
    for (int x : lv) m = x > m ? x : m;
    return m;
}

int main() {
    const int n = 200;
    AdjList g(n);
    for (int i = 0; i + 1 < n; ++i) {
        if (i % 50 == 49) continue;  // break into 4 chains
        g[i].push_back(i + 1);
        g[i + 1].push_back(i);
        if (i + 7 < n && (i / 50) == ((i + 7) / 50)) { g[i].push_back(i + 7); g[i + 7].push_back(i); }
    }
    std::vector<int> lv = bfs_levels(g, 0);
    std::printf("components=%d maxlevel=%d\n", count_components(g), max_level(lv));

    AdjList dag(10);
    for (int i = 0; i < 10; ++i)
        for (int j = i + 1; j < 10; j += 3) dag[i].push_back(j);
    std::vector<int> order;
    bool ok = topo_sort(dag, order);
    std::printf("topo ok=%d first=%d last=%d\n", ok, order.front(), order.back());
    return 0;
}
