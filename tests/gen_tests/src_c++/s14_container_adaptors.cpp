#include <queue>
#include <stack>
#include <vector>
#include <functional>
#include <string>

long pq_kth_smallest_sum(const int *a, int n, int k) {
  std::priority_queue<int, std::vector<int>, std::greater<int>> pq(a, a + n);
  long s = 0;
  for (int i = 0; i < k && !pq.empty(); ++i) { s += pq.top(); pq.pop(); }
  return s;
}

int pq_max_heap(int n) {
  std::priority_queue<int> pq;
  for (int i = 0; i < n; ++i) pq.push((i * 37) % 101);
  return pq.empty() ? -1 : pq.top();
}

bool stack_balanced(const std::string &s) {
  std::stack<char> st;
  for (char c : s) {
    if (c == '(' || c == '[' || c == '{') st.push(c);
    else if (c == ')' || c == ']' || c == '}') {
      if (st.empty()) return false;
      char o = st.top(); st.pop();
      if ((c == ')' && o != '(') || (c == ']' && o != '[') || (c == '}' && o != '{')) return false;
    }
  }
  return st.empty();
}

int queue_josephus(int n, int k) {
  std::queue<int> q;
  for (int i = 1; i <= n; ++i) q.push(i);
  while (q.size() > 1) {
    for (int i = 1; i < k; ++i) { q.push(q.front()); q.pop(); }
    q.pop();
  }
  return q.empty() ? 0 : q.front();
}
