// GNU extended inline asm on x86-64: outputs, inputs, clobbers, constraints, goto.
#include <cstdint>

uint64_t rdtsc_val() {
  uint32_t lo, hi;
  asm volatile("rdtsc" : "=a"(lo), "=d"(hi));
  return (uint64_t(hi) << 32) | lo;
}

int add_asm(int a, int b) {
  int r;
  asm("leal (%1,%2), %0" : "=r"(r) : "r"(a), "r"(b));
  return r;
}

uint32_t bswap_asm(uint32_t x) {
  asm("bswap %0" : "+r"(x));
  return x;
}

void cpuid_asm(uint32_t leaf, uint32_t out[4]) {
  asm volatile("cpuid"
               : "=a"(out[0]), "=b"(out[1]), "=c"(out[2]), "=d"(out[3])
               : "a"(leaf), "c"(0));
}

void compiler_barrier() { asm volatile("" ::: "memory"); }

void pause_spin(int n) {
  for (int i = 0; i < n; ++i) asm volatile("pause");
}

uint64_t mul_wide(uint64_t a, uint64_t b, uint64_t *hi) {
  uint64_t lo;
  asm("mulq %3" : "=a"(lo), "=d"(*hi) : "a"(a), "rm"(b) : "cc");
  return lo;
}

int bit_scan(uint64_t v) {
  uint64_t idx;
  asm("bsfq %1, %0" : "=r"(idx) : "rm"(v) : "cc");
  return (int)idx;
}

int asm_goto_test(int x) {
  asm goto("testl %0, %0\n\tjz %l[zero]" : : "r"(x) : "cc" : zero);
  return 1;
zero:
  return 0;
}

int named_operands(int a, int b) {
  asm("imull %[b], %[a]" : [a] "+r"(a) : [b] "rm"(b) : "cc");
  return a;
}
