// libc++'s branchless sort3/sort4/sort5 for int (libcxx/include/__algorithm/sort.h, LLVM main, Dec 2026),
// rewritten in C with the same steps, as a baseline that real C++ programs run today.
// libc++: Apache License 2.0 with LLVM Exceptions.
#define CSWAP(x, y) do { int r = *(x) < *(y), t = r ? *(x) : *(y); *(y) = r ? *(y) : *(x); *(x) = t; } while (0)
#define PSWAP(x, y, z) do { int r1 = *(z) < *(x), t = r1 ? *(z) : *(x); *(z) = r1 ? *(x) : *(z); \
    int r2 = t < *(y); *(x) = r2 ? *(x) : *(y); *(y) = r2 ? *(y) : t; } while (0)

void LC(sort3)(int *p) { CSWAP(p + 1, p + 2); PSWAP(p, p + 1, p + 2); }
void LC(sort4)(int *p) { CSWAP(p, p + 2); CSWAP(p + 1, p + 3); CSWAP(p, p + 1); CSWAP(p + 2, p + 3); CSWAP(p + 1, p + 2); }
void LC(sort5)(int *p) {
  CSWAP(p, p + 1); CSWAP(p + 3, p + 4); PSWAP(p + 2, p + 3, p + 4);
  CSWAP(p + 1, p + 4); PSWAP(p, p + 2, p + 3); PSWAP(p + 1, p + 2, p + 3);
}
