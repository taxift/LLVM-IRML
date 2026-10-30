// C varargs (va_list/va_arg/va_copy), function pointers, and pointer-to-member functions/data.
#include <cstdarg>

extern "C" int sum_ints(int count, ...) {
  va_list ap;
  va_start(ap, count);
  int s = 0;
  for (int i = 0; i < count; ++i) s += va_arg(ap, int);
  va_end(ap);
  return s;
}

double mixed_args(const char *fmt, ...) {
  va_list ap, ap2;
  va_start(ap, fmt);
  va_copy(ap2, ap);
  double total = 0;
  for (const char *p = fmt; *p; ++p) {
    if (*p == 'i') total += va_arg(ap, int);
    else if (*p == 'd') total += va_arg(ap, double);
    else if (*p == 'l') total += (double)va_arg(ap, long);
  }
  total += va_arg(ap2, int) * 0.0;
  va_end(ap2);
  va_end(ap);
  return total;
}

int call_varargs() { return sum_ints(4, 1, 2, 3, 4) + (int)mixed_args("idl", 1, 2.5, 3L); }

typedef int (*BinOp)(int, int);
static int op_add(int a, int b) { return a + b; }
static int op_mul(int a, int b) { return a * b; }
static int op_sub(int a, int b) { return a - b; }
BinOp ops[] = {op_add, op_mul, op_sub};

int apply_op(int which, int a, int b) { return ops[which % 3](a, b); }
int fold(BinOp f, const int *v, int n, int init) { for (int i = 0; i < n; ++i) init = f(init, v[i]); return init; }

struct Machine {
  int acc = 0;
  int scale = 2;
  void add(int v) { acc += v; }
  void mul(int v) { acc *= v; }
  virtual void reset(int v) { acc = v; }
  virtual ~Machine() = default;
};

typedef void (Machine::*Action)(int);
int run_program(Machine &m, const Action *prog, const int *args, int n) {
  for (int i = 0; i < n; ++i) (m.*prog[i])(args[i]);
  return m.acc;
}
Action pick_action(int k) { return k == 0 ? &Machine::add : k == 1 ? &Machine::mul : &Machine::reset; }
int read_member(const Machine *m, int Machine::*field) { return m->*field; }
int Machine::*pick_field(bool s) { return s ? &Machine::scale : &Machine::acc; }
