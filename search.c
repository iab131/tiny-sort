// Stochastic search (STOKE-style) for short branchless x86-64 sortN programs: mov / cmp / cmovCC.
// Rule set A (default): memory is touched only by the N loads and N stores, which are counted
// but not searched: a store may take any register value right after the instruction that wrote it.
// Rule set A' (env MEM=2): AlphaDev's exact rules: loads are explicit movs, any time, any slot.
// Rule set B (env MEM=1): mov/cmp/cmov may also read an input straight from memory; no preloads.
// Usage: ./search N SLOTS REGS SECONDS SEED [BETA (<0: random per restart)] [START_PROGRAM]
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <time.h>

enum { NOP, MOV, CMP, CMOV };
enum { LT, LE, GT, GE, EQ, NE, NCOND };
static const char *CN[] = {"l", "le", "g", "ge", "e", "ne"};

typedef struct { unsigned char op, a, b, c; } Ins;

#define MAXT 12000
#define MAXL 100
#define MAXR 14
typedef struct { int T; signed char in[MAXT][8], target[8][MAXT], junk[MAXT]; } Tests;
static Tests S, F;  // S: what the search scores on; F: the full check a FOUND program must pass
static int N, L, R, M, MOVONLY;  // M = N with MEM set: rows R..R+N-1 of reg[] are the inputs in memory
static signed char st[MAXR + MAXL][MAXT];  // every value ever written (taps)
static unsigned long long rng = 88172645463325252ULL;
static inline unsigned rnd(unsigned n) {
  rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return (unsigned)(rng % n);
}

// add v twice, with opposite junk in never-written registers, so no program can rely on junk
static void addtest(Tests *X, const int *v) {
  int s[8]; memcpy(s, v, sizeof s);
  for (int i = 0; i < N; i++) for (int j = i + 1; j < N; j++) if (s[j] < s[i]) { int t = s[i]; s[i] = s[j]; s[j] = t; }
  for (int k = 0; k < 2 && X->T < MAXT; k++, X->T++) {
    for (int i = 0; i < N; i++) { X->in[X->T][i] = v[i]; X->target[i][X->T] = s[i]; }
    X->junk[X->T] = k ? -100 : 100;
  }
}

static void allpatterns(Tests *X, int *v, int k) {  // tuples whose values are exactly 0..max
  if (k == N) {
    int seen[8] = {0}, mx = -1;
    for (int i = 0; i < N; i++) { seen[v[i]] = 1; if (v[i] > mx) mx = v[i]; }
    for (int i = 0; i <= mx; i++) if (!seen[i]) return;
    addtest(X, v); return;
  }
  for (int x = 0; x < N; x++) { v[k] = x; allpatterns(X, v, k + 1); }
}

static void randpattern(int *v) {  // half permutations, half with ties
  if (rnd(2)) { for (int i = 0; i < N; i++) v[i] = i; for (int i = N - 1; i > 0; i--) { int j = rnd(i + 1), t = v[i]; v[i] = v[j]; v[j] = t; } return; }
  int used[8] = {0}, rank[8], top = 1 + rnd(N);
  for (int i = 0; i < N; i++) used[v[i] = rnd(top)] = 1;
  for (int i = 0, r = 0; i < 8; i++) rank[i] = used[i] ? r++ : 0;
  for (int i = 0; i < N; i++) v[i] = rank[v[i]];
}

static inline int cond(int c, int s) {  // s = sign(x - y) of the last "cmp x, y"; 2 = no cmp yet
  switch (c) {
    case LT: return s < 0; case LE: return s <= 0; case GT: return s > 0;
    case GE: return s >= 0; case EQ: return s == 0; default: return s != 0;
  }
}

// Static speed estimate, set by cost(): the longest chain of instructions that wait on each other
// (load 5 cycles, cmp and cmov 1, register mov 0 as CPUs rename it) plus LAM cycles per instruction.
static double score, LAM = -1;
static const unsigned char CMASK[NCOND] = {1, 3, 4, 6, 2, 5};  // flag outcomes (lt=1, eq=2, gt=4) a cond accepts

// cost = sum over outputs of the fewest wrong tests among all tapped values
static int cost(const Ins *p, int *len, const Tests *X) {
  static signed char reg[MAXR + 8][MAXT], fl[MAXT];
  int ns = 0, n = 0, T = X->T, bad = 0, flagdef = 0, fready = 0, ready[MAXR + 8], sttime[MAXR + MAXL];
  // def[r]: flag outcomes under which r holds a real value (7 = always). Junk from never-set registers
  // may equal an input on a real CPU, so a cmp may only read registers that always hold real values.
  unsigned char def[MAXR + 8];
  for (int r = 0; r < R + M; r++) { def[r] = r >= R || (r < N && !M) ? 7 : 0; ready[r] = r >= R || (r < N && !M) ? 5 : 0; }
  for (int r = 0; r < R; r++) for (int t = 0; t < T; t++) reg[r][t] = r < N && !M ? X->in[t][r] : X->junk[t];
  for (int r = 0; r < M; r++) for (int t = 0; t < T; t++) reg[R + r][t] = X->in[t][r];
  if (!M) for (int r = 0; r < N; r++) { sttime[ns] = 5; memcpy(st[ns++], reg[r], T); }
  memset(fl, 2, T);
  for (int i = 0; i < L; i++) {
    Ins x = p[i];
    if (x.op == NOP) continue;
    n++;
    if (x.op == MOV) { memcpy(reg[x.a], reg[x.b], T); def[x.a] = def[x.b]; ready[x.a] = ready[x.b]; }
    else if (x.op == CMP) {
      for (int t = 0; t < T; t++) fl[t] = (reg[x.a][t] > reg[x.b][t]) - (reg[x.a][t] < reg[x.b][t]);
      bad += def[x.a] != 7 || def[x.b] != 7;
      for (int r = 0; r < R; r++) if (def[r] != 7) def[r] = 0;  // partial values were tied to the old flags
      flagdef = 1; fready = (ready[x.a] > ready[x.b] ? ready[x.a] : ready[x.b]) + 1;
      continue;
    } else {
      for (int t = 0; t < T; t++) { if (fl[t] == 2) reg[x.a][t] = X->junk[t]; else if (cond(x.c, fl[t])) reg[x.a][t] = reg[x.b][t]; }
      unsigned char cm = CMASK[x.c];
      def[x.a] = flagdef ? (unsigned char)((def[x.b] == 7 ? cm : 0) | (def[x.a] & ~cm)) : 0;
      int m = ready[x.a] > ready[x.b] ? ready[x.a] : ready[x.b];
      ready[x.a] = (m > fready ? m : fready) + 1;
    }
    sttime[ns] = ready[x.a];
    memcpy(st[ns++], reg[x.a], T);
  }
  int tot = 0, crit = 0;
  for (int o = 0; o < N; o++) {
    int best = T, when = 0;
    for (int s = 0; s < ns && best; s++) {
      int m = 0;
      for (int t0 = 0; t0 < T && m < best; t0 += 256)  // stop early once this tap is no better
        for (int t = t0; t < T && t < t0 + 256; t++) m += st[s][t] != X->target[o][t];
      if (m < best) { best = m; when = sttime[s]; }
    }
    tot += best;
    if (when > crit) crit = when;
  }
  *len = n;
  score = crit + 1 + (LAM < 0 ? 0 : LAM * n);  // +1: the last store
  return tot + bad * T * N;
}

static void randins(Ins *x) {
  int k = rnd(10);
  x->op = k < 1 ? NOP : k < 3 ? MOV : k < 5 ? CMP : CMOV;
  x->a = rnd(R); x->b = rnd(R + M); x->c = rnd(NCOND);
  if (x->b == x->a) x->b = (x->a + 1) % R;
  if (MOVONLY && x->op != MOV && x->b >= R) x->b = rnd(R - 1) + (x->a == 0);
}

static void mutate(Ins *p) {
  int k = rnd(6), i = rnd(L), j = rnd(L);
  if (k == 0) randins(&p[i]);
  else if (k == 1) p[i].a = rnd(R);
  else if (k == 2) p[i].b = rnd(R + M);
  else if (k == 3) p[i].c = rnd(NCOND);
  else if (k == 4) { Ins t = p[i]; p[i] = p[j]; p[j] = t; }
  else { Ins t = p[i]; if (i < j) memmove(p + i, p + i + 1, (j - i) * sizeof(Ins)); else memmove(p + j + 1, p + j, (i - j) * sizeof(Ins)); p[j] = t; }
  if (p[i].a == p[i].b) p[i].b = (p[i].a + 1) % R;
  if (MOVONLY && p[i].op != MOV && p[i].b >= R) p[i].b = (p[i].a + 1) % R;
}

static void print(const Ins *p, FILE *f) {
  for (int i = 0; i < L; i++) {
    Ins x = p[i];
    if (x.op == NOP) continue;
    if (x.op == MOV) fprintf(f, "mov");
    else if (x.op == CMP) fprintf(f, "cmp");
    else fprintf(f, "cmov%s", CN[x.c]);
    fprintf(f, " r%d %c%d\n", x.a, x.b < R ? 'r' : 'm', x.b < R ? x.b : x.b - R);
  }
}

int main(int argc, char **argv) {
  if (argc < 6) { fprintf(stderr, "usage: N SLOTS REGS SECONDS SEED [BETA] [START_PROGRAM]\n"); return 1; }
  N = atoi(argv[1]); L = atoi(argv[2]); R = atoi(argv[3]);
  if (N > 8 || L > MAXL || R > MAXR) { fprintf(stderr, "N<=8, SLOTS<=%d, REGS<=%d\n", MAXL, MAXR); return 1; }
  double secs = atof(argv[4]); rng += strtoull(argv[5], 0, 10) * 0x9E3779B97F4A7C15ULL;
  double beta0 = argc > 6 ? atof(argv[6]) : 1.0, beta = beta0;
  if (getenv("MEM") && atoi(getenv("MEM"))) M = N, MOVONLY = atoi(getenv("MEM")) == 2;
  int v[8];
  // shortcut: for N >= 7 the full check is a random sample; verify.py then checks every pattern
  if (N <= 6) allpatterns(&F, v, 0); else while (F.T < MAXT) { randpattern(v); addtest(&F, v); }
  int same = F.T <= 1200;  // small N: search on every pattern
  if (same) S = F; else while (S.T < 800) { randpattern(v); addtest(&S, v); }

  Ins p[MAXL], q[MAXL], start[MAXL]; int nstart = 0;
  if (argc > 7) {  // start every restart from a known correct program, padded with NOPs
    FILE *f = fopen(argv[7], "r"); char op[16], kb; int a, b;
    if (!f) { perror(argv[7]); return 1; }
    while (nstart < MAXL && fscanf(f, "%15s r%d %c%d", op, &a, &kb, &b) == 4) {
      Ins x = {CMOV, a, kb == 'm' ? R + b : b, 0};
      if (!strcmp(op, "mov")) x.op = MOV; else if (!strcmp(op, "cmp")) x.op = CMP;
      else for (int c = 0; c < NCOND; c++) if (!strcmp(op + 4, CN[c])) x.c = c;
      start[nstart++] = x;
    }
    fclose(f);
    if (nstart > L) { fprintf(stderr, "start program longer than SLOTS\n"); return 1; }
  }
  clock_t end = clock() + (clock_t)(secs * CLOCKS_PER_SEC);
  long iters = 0;
  // env SPEED=lam: once correct, minimise the speed estimate (chain + lam per instruction), not the length
  if (getenv("SPEED")) LAM = atof(getenv("SPEED"));
  double bestobj = 1e9;
  // env DUMP=K: also print every distinct correct program whose length (or speed estimate, with SPEED) is <= K
  // env DUMPSLACK=x instead: every distinct correct program within x of the best found so far
  double dumpmax = getenv("DUMP") ? atof(getenv("DUMP")) : -1; long dumped = 0;
  double slack = getenv("DUMPSLACK") ? atof(getenv("DUMPSLACK")) : -1;
  static unsigned long long seen[1 << 22];
  while (clock() < end) {  // restarts
    for (int i = 0; i < L; i++) { if (nstart) p[i] = (Ins){NOP, 0, 0, 0}; else randins(&p[i]); }
    for (int i = 0; i < nstart; i++) p[i] = start[i];
    if (beta0 < 0) beta = 1.5 + rnd(1000) / 100.0;
    int len, c = cost(p, &len, &S); double sc = score;
    for (long it = 0; it < 4000000 && clock() < end; it++, iters++) {
      memcpy(q, p, sizeof(Ins) * L);
      mutate(q); if (rnd(2)) mutate(q);
      int ql, qc = cost(q, &ql, &S); double qs = score;
      double d = (qc - c) + (qc == 0 && c == 0 ? (LAM < 0 ? 0.3 * (ql - len) : qs - sc) : 0);  // once correct, pull toward the goal
      if (d <= 0 || exp(-beta * d) * 4294967296.0 > rnd(4294967295U)) {
        memcpy(p, q, sizeof(Ins) * L); c = qc; len = ql; sc = qs;
        double obj = LAM < 0 ? len : sc;
        if (c == 0 && (obj <= dumpmax || (slack >= 0 && obj <= bestobj + slack)) && dumped < 200000) {
          unsigned long long h = 1469598103934665603ULL;  // FNV-1a over the real instructions
          for (int i = 0; i < L; i++) if (p[i].op != NOP) { h = (h ^ (p[i].op | p[i].a << 8 | p[i].b << 16 | p[i].c << 24)) * 1099511628211ULL; }
          unsigned k = h & ((1 << 22) - 1);
          while (seen[k] && seen[k] != h) k = (k + 1) & ((1 << 22) - 1);
          int fl;
          if (!seen[k] && (same || !cost(p, &fl, &F))) {
            seen[k] = h; dumped++;
            printf("CAND core=%d score=%.2f\n", len, sc); print(p, stdout); printf("END\n");
          }
        }
      }
      if (c == 0 && (LAM < 0 ? len : sc) < bestobj) {
        int fl;
        if (!same && cost(p, &fl, &F)) {  // passed the sample only: add tests and keep going
          for (int k = 0; k < 20; k++) { randpattern(v); addtest(&S, v); }
          c = cost(p, &len, &S); sc = score; continue;
        }
        bestobj = LAM < 0 ? len : sc;
        printf("FOUND core=%d total=%d score=%.2f\n", len, len + (M ? N : 2 * N), sc);
        print(p, stdout); printf("END\n"); fflush(stdout);
      }
    }
  }
  fprintf(stderr, "iters=%ld best=%.2f tests=%d\n", iters, bestobj, S.T);
  return 0;
}
