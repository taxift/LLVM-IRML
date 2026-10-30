// Multiple inheritance: this-adjusting thunks and base-pointer conversions.
struct Readable {
  virtual ~Readable() = default;
  virtual int read(char *buf, int n) = 0;
  int reads = 0;
};

struct Writable {
  virtual ~Writable() = default;
  virtual int write(const char *buf, int n) = 0;
  virtual void flush() {}
  int writes = 0;
};

struct Stream : Readable, Writable {
  char data[64];
  int pos = 0;
  int read(char *buf, int n) override {
    int k = 0;
    while (k < n && pos > 0) buf[k++] = data[--pos];
    ++reads;
    return k;
  }
  int write(const char *buf, int n) override {
    int k = 0;
    while (k < n && pos < 64) data[pos++] = buf[k++];
    ++writes;
    return k;
  }
  void flush() override { pos = 0; }
};

int write_through(Writable *w, const char *s, int n) {
  int r = w->write(s, n);
  w->flush();
  return r;
}

Writable *as_writable(Stream *s) { return s; }
Readable *as_readable(Stream *s) { return s; }
Stream *from_writable(Writable *w) { return static_cast<Stream *>(w); }

Stream *make_stream() { return new Stream(); }
void delete_via_writable(Writable *w) { delete w; }

int roundtrip(Stream &s, char *out) {
  Writable &w = s;
  Readable &r = s;
  w.write("hello", 5);
  return r.read(out, 5);
}
