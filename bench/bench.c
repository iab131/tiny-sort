// Check every routine natively on every tie pattern, then time it.
// Throughput: sort many independent arrays back to back.
// Latency: each array's first number depends on every output of the previous sort, so sorts cannot overlap.
// Build: gcc -O2 -o bench bench.c sorts.s libcxx_clang.s libcxx_sorts.c '-DLC(x)=lcg_##x'   (x86-64 Linux)
// -DPASSES=.. and -DRANDCHECK=.. make it quicker for screening big pools.
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include "sorts.h"

#define NS (sizeof SORTS / sizeof SORTS[0])
#define M 4096    // arrays per pass (fits in L1/L2: 4096 * 32 bytes)
#ifndef PASSES
#define PASSES 400
#endif
#ifndef RANDCHECK
#define RANDCHECK 200000
#endif

static unsigned long long rng = 0x9E3779B97F4A7C15ULL;
static unsigned rnd(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return (unsigned)rng; }
static int cmp(const void *a, const void *b) { int x = *(const int *)a, y = *(const int *)b; return (x > y) - (x < y); }
static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec * 1e9 + t.tv_nsec; }

static long checked;
static int check_all(void (*f)(int *), int n, int *v, int k) {  // every tuple with values exactly 0..max
  if (k == n) {
    int seen[8] = {0}, mx = -1;
    for (int i = 0; i < n; i++) { seen[v[i]] = 1; if (v[i] > mx) mx = v[i]; }
    for (int i = 0; i <= mx; i++) if (!seen[i]) return 1;
    int a[8], s[8]; memcpy(a, v, sizeof a); memcpy(s, v, sizeof s);
    f(a); qsort(s, n, sizeof(int), cmp); checked++;
    return !memcmp(a, s, n * sizeof(int));
  }
  for (int x = 0; x < n; x++) { v[k] = x; if (!check_all(f, n, v, k + 1)) return 0; }
  return 1;
}

static int cmpd(const void *a, const void *b) { double x = *(const double *)a, y = *(const double *)b; return (x > y) - (x < y); }

int main(void) {
  static int src[9][M][8], buf[M][8];  // src[n] holds the inputs for sorting n numbers
  static double tput[NS][PASSES], lat[NS][PASSES];
  volatile int zero_v = 0; int zero = zero_v;  // a zero the compiler cannot see
  for (int n = 3; n <= 8; n++)
    for (int j = 0; j < M; j++) for (int i = 0; i < n; i++) src[n][j][i] = (rnd() % 2) ? (int)rnd() : (int)(rnd() % 4);

  int bad = 0; static char good[NS];
  for (size_t s = 0; s < NS; s++) {
    int v[8]; checked = 0;
    int ok = check_all(SORTS[s].f, SORTS[s].n, v, 0);
    for (int t = 0; ok && t < RANDCHECK; t++) {  // random full-range inputs
      int a[8], b[8]; for (int i = 0; i < SORTS[s].n; i++) a[i] = b[i] = (int)rnd();
      SORTS[s].f(a); qsort(b, SORTS[s].n, sizeof(int), cmp); ok = !memcmp(a, b, SORTS[s].n * sizeof(int));
    }
    printf("check %-4s %2d instr: %s (%ld tie patterns + %d random)\n", SORTS[s].name, SORTS[s].count, ok ? "OK" : "WRONG", checked, RANDCHECK);
    bad |= !ok; good[s] = ok;
  }
#ifndef KEEPGOING  // -DKEEPGOING: screening a pool, so leave wrong routines out instead of stopping
  if (bad) { printf("CHECK FAILED\n"); return 1; }
#endif

  for (int p = 0; p < PASSES; p++)
    for (size_t s = 0; s < NS; s++) if (good[s]) {  // interleave routines so clock drift hits all of them alike
      int n = SORTS[s].n; void (*f)(int *) = SORTS[s].f;
      memcpy(buf, src[n], sizeof buf);
      double t0 = now();
      for (int j = 0; j < M; j++) f(buf[j]);
      double t1 = now();
      memcpy(buf, src[n], sizeof buf);
      double t2 = now();
      for (int j = 1; j < M; j++) {  // the next sort waits for every output of this one
        f(buf[j - 1]); int all = 0;
        for (int i = 0; i < n; i++) all |= buf[j - 1][i];
        buf[j][0] += all * zero;
      }
      f(buf[M - 1]);
      double t3 = now();
      tput[s][p] = (t1 - t0) / M; lat[s][p] = (t3 - t2) / M;
    }
  printf("\nns per sort, median of %d passes of %d arrays (lower is better)\n", PASSES, M);
  printf("%-4s %6s %11s %10s\n", "name", "instr", "throughput", "latency");
  for (size_t s = 0; s < NS; s++) if (good[s]) {
    qsort(tput[s], PASSES, sizeof(double), cmpd); qsort(lat[s], PASSES, sizeof(double), cmpd);
    printf("%-4s %6d %11.3f %10.3f\n", SORTS[s].name, SORTS[s].count, tput[s][PASSES / 2], lat[s][PASSES / 2]);
  }
  return 0;
}
