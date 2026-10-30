// Anonymous namespaces, static/weak symbols, visibility, constructor attributes,
// global objects with ctors/dtors, placement new and aligned new.
#include <new>
#include <cstddef>

extern "C" int ext_hook(int);

namespace {
int hidden_counter = 0;
int internal_helper(int x) { return x * 3 + hidden_counter; }
}  // namespace

static int file_static = 17;
static int static_func(int x) { return x + file_static; }

__attribute__((weak)) int weak_default(int x) { return x + 1; }
extern "C" __attribute__((weak)) int maybe_missing(int);
__attribute__((visibility("hidden"))) int hidden_fn(int x) { return x - 1; }
__attribute__((visibility("protected"))) int protected_fn(int x) { return x * 5; }
__attribute__((visibility("default"))) int public_fn(int x) { return internal_helper(x) + static_func(x); }

__attribute__((constructor(101))) void early_init() { hidden_counter = 5; }
__attribute__((constructor)) void late_init() { hidden_counter += ext_hook(1); }
__attribute__((destructor)) void shutdown_hook() { ext_hook(-1); }

struct GlobalObj {
  int v;
  GlobalObj() : v(ext_hook(42)) {}
  ~GlobalObj() { ext_hook(v); }
};
GlobalObj global_obj;
static GlobalObj static_obj;
inline GlobalObj inline_obj;  // COMDAT with guard

int call_maybe(int x) { return maybe_missing ? maybe_missing(x) : weak_default(x); }
int globals_sum() { return global_obj.v + static_obj.v + inline_obj.v; }

struct alignas(64) Wide { float lanes[16]; Wide() : lanes{} {} ~Wide() { ext_hook(1); } };

Wide *place(void *storage) { return new (storage) Wide(); }
void unplace(Wide *w) { w->~Wide(); }
Wide *heap_wide() { return new Wide(); }           // aligned operator new
void free_wide(Wide *w) { delete w; }              // aligned operator delete
Wide *heap_wide_array(std::size_t n) { return new Wide[n]; }
void free_wide_array(Wide *w) { delete[] w; }
void *raw_aligned(std::size_t n) { return ::operator new(n, std::align_val_t(128)); }
void raw_aligned_free(void *p) { ::operator delete(p, std::align_val_t(128)); }
int *nothrow_alloc(std::size_t n) { return new (std::nothrow) int[n]; }
