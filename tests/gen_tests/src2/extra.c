int asmgoto(int x) { asm goto("testl %0, %0; jne %l1" :: "r"(x) :: yes); return 0; yes: return 1; }
int asmgoto_out(int x) { int y; asm goto("movl %1, %0; jmp %l2" : "=r"(y) : "r"(x) :: lbl); return y; lbl: return -y; }
void gather(float *restrict out, const float *restrict in, const int *restrict idx, int n) { for (int i = 0; i < n; i++) out[i] = in[idx[i]] * 2.0f; }
void scatter_ptrs(int **p, int n) { for (int i = 0; i < n; i++) *p[i] += 1; }
long double ld(long double a, long double b) { return a * b + 1.0L; }
__float128 q(__float128 a) { return a * a; }
_Complex long double cld(_Complex long double a) { return a * a; }
__bf16 bf(__bf16 a, __bf16 b) { return a + b; }
float fatomic(float *p) { return __atomic_fetch_add(p, 1.0f, __ATOMIC_SEQ_CST); }
enum Color { RED = 1, GREEN = 5, BLUE = -3 }; enum Color gc_ = GREEN;
struct Flex { int n; int data[]; };
struct Flex fl = { 3 };
int sel(int c, int a, int b) { return c ? a : b; }
float fneg(float x) { return -x; }
