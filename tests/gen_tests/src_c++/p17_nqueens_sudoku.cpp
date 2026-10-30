// Backtracking: N-queens counting with bitmasks and a Sudoku solver.
#include <cstdio>
#include <cstdint>

long nqueens_count(int n, int row, uint32_t cols, uint32_t d1, uint32_t d2) {
    if (row == n) return 1;
    long total = 0;
    uint32_t full = (1u << n) - 1;
    uint32_t avail = full & ~(cols | d1 | d2);
    while (avail) {
        uint32_t bit = avail & (0u - avail);
        avail ^= bit;
        total += nqueens_count(n, row + 1, cols | bit, (d1 | bit) << 1, (d2 | bit) >> 1);
    }
    return total;
}

bool sudoku_ok(const int g[81], int pos, int v) {
    int r = pos / 9, c = pos % 9;
    for (int i = 0; i < 9; ++i) {
        if (g[r * 9 + i] == v || g[i * 9 + c] == v) return false;
    }
    int br = r / 3 * 3, bc = c / 3 * 3;
    for (int i = 0; i < 3; ++i)
        for (int j = 0; j < 3; ++j)
            if (g[(br + i) * 9 + bc + j] == v) return false;
    return true;
}

bool sudoku_solve(int g[81], long &nodes) {
    int pos = -1;
    for (int i = 0; i < 81; ++i)
        if (g[i] == 0) { pos = i; break; }
    if (pos < 0) return true;
    for (int v = 1; v <= 9; ++v) {
        if (!sudoku_ok(g, pos, v)) continue;
        ++nodes;
        g[pos] = v;
        if (sudoku_solve(g, nodes)) return true;
        g[pos] = 0;
    }
    return false;
}

bool sudoku_valid(const int g[81]) {
    for (int i = 0; i < 81; ++i) {
        int v = g[i];
        int copy[81];
        for (int k = 0; k < 81; ++k) copy[k] = g[k];
        copy[i] = 0;
        if (v < 1 || v > 9 || !sudoku_ok(copy, i, v)) return false;
    }
    return true;
}

int main() {
    for (int n = 4; n <= 10; ++n) std::printf("queens(%d) = %ld\n", n, nqueens_count(n, 0, 0, 0, 0));
    const char *puzzle =
        "530070000600195000098000060800060003400803001700020006060000280000419005000080079";
    int g[81];
    for (int i = 0; i < 81; ++i) g[i] = puzzle[i] - '0';
    long nodes = 0;
    bool solved = sudoku_solve(g, nodes);
    std::printf("sudoku solved=%d valid=%d nodes=%ld\n", solved, sudoku_valid(g), nodes);
    for (int r = 0; r < 9; ++r) {
        for (int c = 0; c < 9; ++c) std::printf("%d", g[r * 9 + c]);
        std::printf("\n");
    }
    return 0;
}
