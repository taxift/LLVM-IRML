// Destructors and RAII objects running during stack unwinding (landing pads, cleanups).
extern "C" void log_event(int);
extern "C" int external_work(int);

struct Guard {
  int id;
  explicit Guard(int i) : id(i) { log_event(id); }
  ~Guard() { log_event(-id); }
};

struct Resource {
  int *buf;
  explicit Resource(int n) : buf(new int[n]) {}
  ~Resource() { delete[] buf; }
  Resource(const Resource &) = delete;
  Resource &operator=(const Resource &) = delete;
};

int chain(int x) {
  Guard a(1);
  Resource r(16);
  r.buf[0] = external_work(x);
  Guard b(2);
  if (r.buf[0] > 10) {
    Guard c(3);
    r.buf[1] = external_work(r.buf[0]);
    return r.buf[1];
  }
  Guard d(4);
  return external_work(r.buf[0] + 1);
}

int arrays_of_guards(int n) {
  Guard gs[3] = {Guard(10), Guard(11), Guard(12)};
  return external_work(n) + gs[1].id;
}

int caught(int x) {
  try {
    Guard g(99);
    return chain(x);
  } catch (...) {
    Guard h(100);
    return -1;
  }
}

struct Composite {
  Guard g1{20};
  Resource r{8};
  Guard g2{21};
};

Composite *make_composite() { return new Composite(); }
void free_composite(Composite *c) { delete c; }
