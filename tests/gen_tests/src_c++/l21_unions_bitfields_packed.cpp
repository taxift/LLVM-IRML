// Unions, bitfields, packed structs, alignas, and anonymous unions/structs.
#include <cstdint>

union FloatBits {
  float f;
  uint32_t u;
  struct { uint32_t mantissa : 23, exponent : 8, sign : 1; } parts;
};

struct Flags {
  unsigned ready : 1;
  unsigned mode : 3;
  signed level : 5;
  unsigned : 0;          // force next field to new unit
  unsigned long long id : 40;
  bool enabled : 1;
};

struct __attribute__((packed)) Header {
  uint8_t tag;
  uint32_t length;
  uint16_t flags;
  uint64_t offset;
};

struct alignas(64) CacheLine { int counter; char pad[4]; };
struct Aligned32 { alignas(32) float v[8]; int n; };

struct Variant {
  int kind;
  union { int i; double d; const char *s; };
};

int float_exponent(float f) { FloatBits b; b.f = f; return (int)b.parts.exponent - 127; }
float flip_sign(float f) { FloatBits b; b.f = f; b.u ^= 0x80000000u; return b.f; }
void set_flags(Flags &f, unsigned mode, int level) { f.ready = 1; f.mode = mode; f.level = level; f.enabled = true; }
int read_level(const Flags &f) { return f.level + (int)f.mode; }
unsigned long long bump_id(Flags &f) { return ++f.id; }
uint32_t header_length(const Header *h) { return h->length; }
void write_header(Header *h, uint64_t off) { h->offset = off; h->flags |= 1; }
uint64_t sum_offsets(const Header *h, int n) { uint64_t s = 0; for (int i = 0; i < n; ++i) s += h[i].offset; return s; }
int sizes() { return sizeof(Header) + sizeof(Flags) * 100 + alignof(CacheLine) * 10000 + alignof(Aligned32); }
void bump_lines(CacheLine *c, int n) { for (int i = 0; i < n; ++i) c[i].counter++; }
double variant_value(const Variant &v) { return v.kind == 0 ? v.i : v.kind == 1 ? v.d : (double)v.s[0]; }
