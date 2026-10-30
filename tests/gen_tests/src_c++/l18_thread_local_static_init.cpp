// thread_local variables (with dynamic init/TLS wrappers) and guarded static locals.
extern "C" int compute_seed(int);

struct Registry {
  int entries[8];
  int count;
  Registry() : count(compute_seed(1)) { for (int i = 0; i < 8; ++i) entries[i] = i; }
  ~Registry();
};
Registry::~Registry() { compute_seed(-count); }

Registry &registry() {
  static Registry r;  // guarded init + atexit
  return r;
}

int lazy_value(int x) {
  static int v = compute_seed(x);  // dynamic init with __cxa_guard
  return v;
}

int constant_static() {
  static int k = 42;  // constant init, no guard
  return ++k;
}

thread_local int tl_counter = 0;
thread_local int tl_dynamic = compute_seed(7);
thread_local Registry tl_registry;
static thread_local long tl_local_static = 5;

int bump_tl() { return ++tl_counter; }
int read_tl_dynamic() { return tl_dynamic; }
int tl_registry_count() { return tl_registry.count; }
long bump_local_static() { return tl_local_static += 3; }

int *tl_address() { return &tl_counter; }

int func_scope_tl() {
  thread_local int calls = compute_seed(3);
  return ++calls;
}

int registry_sum() {
  Registry &r = registry();
  int s = 0;
  for (int i = 0; i < 8; ++i) s += r.entries[i];
  return s + r.count;
}
