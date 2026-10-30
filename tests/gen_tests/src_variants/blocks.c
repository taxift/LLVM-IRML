int apply(int (^b)(int), int x) { return b(x); }
int useb(int k) { __block int acc = 0; int r = apply(^(int y) { acc += y; return y * k; }, 3); return r + acc; }
