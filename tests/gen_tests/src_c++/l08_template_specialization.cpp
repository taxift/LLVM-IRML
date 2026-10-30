// Class template full/partial specialization and function template specialization.
template <typename T> struct Traits {
  static constexpr int size = sizeof(T);
  static int describe() { return 0; }
};
template <> struct Traits<double> {
  static constexpr int size = 8;
  static int describe() { return 1; }
};
template <typename T> struct Traits<T *> {
  static constexpr int size = sizeof(void *);
  static int describe() { return 2 + Traits<T>::describe(); }
};
template <typename T, int N> struct Traits<T[N]> {
  static constexpr int size = N * sizeof(T);
  static int describe() { return 100 + N; }
};

template <typename A, typename B> struct Pair { static int kind() { return 0; } };
template <typename A> struct Pair<A, A> { static int kind() { return 1; } };
template <typename A> struct Pair<A, int> { static int kind() { return 2; } };

template <typename T> T max_of(const T *p, int n) {
  T m = p[0];
  for (int i = 1; i < n; ++i) if (p[i] > m) m = p[i];
  return m;
}
template <> const char *max_of<const char *>(const char *const *p, int n) { return p[n - 1]; }

template int max_of<int>(const int *, int);
template float max_of<float>(const float *, int);
template long max_of<long>(const long *, int);

int describe_all() {
  return Traits<int>::describe() + Traits<double>::describe() +
         Traits<double **>::describe() + Traits<char[7]>::describe() +
         Pair<float, double>::kind() + Pair<char, char>::kind() + Pair<long, int>::kind();
}

int size_sum() { return Traits<char[5]>::size + Traits<short *>::size + Traits<long>::size; }
