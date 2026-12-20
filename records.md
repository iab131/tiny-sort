# Records to beat: branchless x86-64 sort of 3, 4, 5 ints

Count = number of x86-64 instructions, as in AlphaDev (loads and stores count, `ret` does not).

| Routine | Human benchmark (AlphaDev paper) | AlphaDev paper | AlphaDev published code | Other |
|---|---|---|---|---|
| sort3 | 18 | 17 ("no shorter program exists") | 17 | Neri 2023: 15 branchless (uses a lookup table), 14 with a loop |
| sort4 | 28 | 28 | 28 | |
| sort5 | 46 | 42 | 43 | |

Sources
- Mankowitz et al., "Faster sorting algorithms discovered using deep reinforcement learning", Nature 618 (2023). Table 1 numbers as quoted in summaries; not read from the paper itself.
- github.com/google-deepmind/alphadev, README and `sort_functions_test.cc`: Sort3AlphaDev 17, Sort4AlphaDev 28, Sort5AlphaDev 43.
  Those routines read memory only with `mov`; `cmp` and `cmov` use registers only.
- Cassio Neri, "Shorter and faster than Sort3AlphaDev", arXiv 2307.14503 (2023).

Two rule sets used here
- **A (AlphaDev's)**: `mov`, `cmp`, `cmovCC`; memory is touched only by `mov` loads and stores.
- **B (memory operands)**: same instructions, but `cmp` and `cmov` may also read an input straight from memory
  (`cmp 8(%rdi), %eax`, `cmovl 8(%rdi), %eax`). This is ordinary x86-64; AlphaDev's routines do not use it.

More sources found later
- Marcel Ullrich and Sebastian Hack, "Synthesis of Sorting Kernels" (2024). Same mov/cmp/cmovl/cmovg model,
  registers only, loads and stores not counted. Optimal core lengths 11 (n=3) and 20 (n=4, proven by a
  two-week exhaustive search); about 33 (n=5) and about 45 (n=6), not proven. Inputs are distinct numbers only.
- Mimicry, "Faster sorting beyond DeepMind's AlphaDev" (2023): sort3 14 and sort4 23 (unsigned, lookup table
  with sbb/adc), SIMD sort3 9 and sort4 12. Different instructions, so not comparable.
