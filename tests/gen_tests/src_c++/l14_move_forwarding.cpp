// Move semantics, rvalue references, perfect forwarding, and std::move/std::forward.
#include <utility>
#include <cstring>

struct Buffer {
  char *data;
  unsigned len;
  explicit Buffer(unsigned n) : data(new char[n]), len(n) { std::memset(data, 0, n); }
  Buffer(const Buffer &o) : data(new char[o.len]), len(o.len) { std::memcpy(data, o.data, len); }
  Buffer(Buffer &&o) noexcept : data(o.data), len(o.len) { o.data = nullptr; o.len = 0; }
  Buffer &operator=(Buffer o) noexcept { std::swap(data, o.data); std::swap(len, o.len); return *this; }
  ~Buffer() { delete[] data; }
};

int sink_lvalue(const Buffer &b) { return 1 + (int)b.len; }
int sink_rvalue(Buffer &&b) { Buffer local(std::move(b)); return 2 + (int)local.len; }

template <typename T> int dispatch(T &&t) {
  if constexpr (std::is_lvalue_reference_v<T>) return sink_lvalue(t);
  else return sink_rvalue(std::forward<T>(t));
}

template <typename T, typename... Args> T *construct(Args &&...args) {
  return new T(std::forward<Args>(args)...);
}

int use_dispatch(unsigned n) {
  Buffer a(n);
  int r = dispatch(a);
  r += dispatch(Buffer(n * 2));
  r += dispatch(std::move(a));
  return r;
}

Buffer make_buffer(unsigned n) {
  Buffer b(n);
  b.data[0] = 'x';
  return b;  // NRVO or move
}

Buffer *heap_copy(const Buffer &b) { return construct<Buffer>(b); }
Buffer *heap_move(Buffer &b) { return construct<Buffer>(std::move(b)); }
void assign(Buffer &dst, Buffer &src) { dst = src; }
void assign_move(Buffer &dst, Buffer &src) { dst = std::move(src); }
void swap_bufs(Buffer &a, Buffer &b) { std::swap(a, b); }
