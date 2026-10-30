// Computed goto (labels as values), switch jump tables, volatile, and branch builtins.
int interpret(const unsigned char *code, int n) {
  static void *dispatch[] = {&&op_inc, &&op_dec, &&op_dbl, &&op_halt};
  int acc = 0, pc = 0;
#define NEXT() do { if (pc >= n) return acc; goto *dispatch[code[pc++] & 3]; } while (0)
  NEXT();
op_inc: ++acc; NEXT();
op_dec: --acc; NEXT();
op_dbl: acc *= 2; NEXT();
op_halt: return acc;
#undef NEXT
}

int plain_goto(int n) {
  int i = 0, s = 0;
loop:
  if (i >= n) goto done;
  s += i * i;
  ++i;
  goto loop;
done:
  return s;
}

int dense_switch(int x) {
  switch (x) {
  case 0: return 11; case 1: return 23; case 2: return 37; case 3: return 41;
  case 4: return 59; case 5: return 61; case 6: return 79; case 7: return 83;
  default: return -1;
  }
}

extern "C" void do_work(int);
void call_switch(int x) {
  switch (x) {
  case 10: do_work(1); break; case 11: do_work(2); break; case 12: do_work(3);
  [[fallthrough]];
  case 13: do_work(4); break; case 15: do_work(5); break; case 1000: do_work(6); break;
  default: do_work(0);
  }
}

volatile int mmio_reg;
void poll_device(int n) { for (int i = 0; i < n; ++i) mmio_reg = i; }
int read_twice() { return mmio_reg + mmio_reg; }

int likely_path(int x) {
  if (__builtin_expect(x > 0, 1)) return x * 2;
  if (x < -100) [[unlikely]] return 0;
  return -x;
}

int assume_div(int x, int d) { __builtin_assume(d > 0); return x / d; }

int unreachable_switch(int x) {
  switch (x & 3) {
  case 0: return 5; case 1: return 9; case 2: return 13; case 3: return 17;
  }
  __builtin_unreachable();
}
