extern "C" __attribute__((visibility("default"))) int add(int a, int b) { return a + b; }
template <class T> T mx(T a, T b) { return a > b ? a : b; }
template int mx<int>(int,int); template double mx<double>(double,double);
