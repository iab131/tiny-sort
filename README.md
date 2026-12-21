# tiny-sort: shorter branchless x86 sorts than AlphaDev

In 2023 DeepMind's AlphaDev found short assembly routines that sort 3 to 8 integers, and the sort3 and sort5
routines went into LLVM's C++ standard library. This folder searches for shorter routines of the same kind.

Write-up: https://tinysort.enhebai.com (the essay, text charts, and a panel that steps through every routine).

## Results (instruction count, lower is better)

| Numbers sorted | AlphaDev code (GitHub) | AlphaDev paper | Ullrich & Hack 2024 | **Ours, AlphaDev's rules** | **Ours, memory operands** |
|---|---|---|---|---|---|
| 3 | 17 | 17 | 17 (proven) | 17 | **15** |
| 4 | 28 | 28 | 28 (proven) | 28 | **26** |
| 5 | 43 | 42 | ≈43 | 42 | **40** |
| 6 | 57 | – | ≈57 | **56** | **54** |
| 7 | 76 | – | – | **75** | **70** |
| 8 | 91 | – | – | **90** | **86** |

Bold = shorter than every published number we found.
Ullrich & Hack count only the middle part (no loads or stores); we added 2 per number to compare.

**AlphaDev's rules** (column 5): only `mov`, `cmp` and `cmovCC`; only `mov` touches memory. These are
exactly the instructions in AlphaDev's published code, and we count the same way (loads and stores count,
`ret` does not). `compare_alphadev.py` runs AlphaDev's own code through our checker and gets their numbers.

**Memory operands** (column 6): the same three instructions, but `cmp` and `cmov` may also read a number
straight from memory, as in `cmp 8(%rdi), %eax`. This is ordinary x86-64. AlphaDev's code never does it.
It saves load instructions.

## How we know they are correct

The checker (`verify.py`) builds each program with clang as real x86-64 machine code and runs it in the
Unicorn x86 emulator. It runs every tie pattern (for 8 numbers, all 545,835 ways 8 numbers can be ordered,
ties included) and 20,000 random 32-bit inputs, with random junk in unused registers. The programs only
compare and move numbers, so passing every tie pattern proves them correct for every input.
`./check_all.sh` re-checks all of them.

They were also run natively on five real x86 CPUs (`bench/`): two Intel Xeons, AMD EPYC 7B13 (Zen 3) and
AMD EPYC 9J14 (Zen 4). Every routine passed every tie pattern plus 200,000 random inputs on each.
A GitHub Actions job repeats this check on every push.

## Speed: shorter is not always faster

Time per sort, ours under AlphaDev's rules vs AlphaDev, throughput / latency (minus means ours is faster):

| CPU | sort4 | sort5 | sort6 | sort7 | sort8 |
|---|---|---|---|---|---|
| AMD EPYC 7B13 (Zen 3) | -10% / -5% | +8% / +8% | +6% / +6% | **-9% / -9%** | +1% / +1% |
| AMD EPYC 9J14 (Zen 4) | +11% / +11% | -6% / +0% | +4% / +9% | **-6% / -7%** | +11% / +11% |
| Intel Xeon Platinum 8581C | +15% / +4% | -0% / -15% | +7% / +10% | **-0% / -9%** | +9% / +9% |
| Intel Xeon @ 2.80GHz (n2) | +8% / +4% | +1% / -10% | +4% / +4% | **-4% / -3%** | +4% / +3% |

Only the 75-instruction sort7 is both shorter and at least as fast on every CPU tested. The 56-instruction
sort6 and 90-instruction sort8 are shorter but slower. The search optimised length, not time.
Full numbers, including the memory-operand versions, are in `bench/summary.md` and `bench/results/`.
Each routine saves the callee-saved registers it uses (push/pop), and that cost is included.

## Speed search: sorts of 3, 4 and 5 numbers

libc++ (LLVM's C++ standard library) has special code only for 2 to 5 numbers, so we also searched for the
*fastest* sorts of 3, 4 and 5, not the shortest. The search (`SPEED=` in `search.c`) estimates speed by the
longest chain of instructions that wait on each other, and saves every near-best variant (`DUMPSLACK=`).
About 45,000 variants were checked and timed natively on an AMD EPYC Zen 4 server; 12 finalists were then
timed 9 times each (separate processes) on five chips. Each finalist passed every tie pattern on every chip.

Best finalist per size, time per sort vs AlphaDev's routine, throughput / latency (minus means ours is faster):

| CPU | sort3 (18 instr) | sort4 (27 instr) | sort5 (43 instr) |
|---|---|---|---|
| AMD EPYC 7B13 (Zen 3), c2d | +0% / **-12%** | -0% / **-3%** | +0% / **-10%** |
| AMD EPYC 7B13 (Zen 3), n2d | +0% / **-12%** | -1% / **-3%** | -0% / **-10%** |
| AMD EPYC 9J14 (Zen 4) | +13% / **-7%** | **-10%** / **-5%** | +0% / **-7%** |
| Intel Xeon Platinum 8581C | +1% / **-8%** | +0% / **-2%** | -0% / +1% |
| Intel Xeon @ 2.80GHz, n2 | +5% / **-3%** | +4% / **-2%** | +0% / **-3%** |

What this means:
- **Latency** (one sort waiting for the last) is lower than AlphaDev's on almost every chip: 2–12% for sort3
  and sort4, 3–10% for sort5 except +1% on the newest Intel.
- **Throughput** (many independent sorts) is the same as AlphaDev's on most chips, but sort3 is 5–13% worse
  on two of them. AlphaDev's sort3 throughput also jumps between two levels from run to run on some chips.
- So this is a modest gain, not a clear win on every chip. sort5 comes closest: same throughput everywhere,
  and lower latency on four of five chips.
- Against what C++ programs run today (libc++'s C++ code built by clang), our sort5 is 2–13% faster in
  throughput and 14–25% faster in latency on every chip. But AlphaDev's assembly already beats libc++ by
  similar amounts, so most of that gain comes from hand-written assembly, not from our search.
- libc++ ships C++, not assembly, and a compiler is free to reorder instructions. These timings hold for the
  exact instruction order in `best/fast_sort*.s`; whether a C++ version keeps the gain is not tested.

Files: `best/fast_sort3_18.s`, `best/fast_sort4_27.s`, `best/fast_sort5_43.s`; all finalists, every run and
`summary.md` (worst case over chips) in `bench/final/`; `bench/libcxx_sorts.c` is libc++'s code rewritten in C.


- **Registers.** Like AlphaDev's counts, ours do not count saving callee-saved registers (rbx, rbp,
  r12–r15); our sort7 and sort8 need fewer of those saves than AlphaDev's.
- **Other rule sets.** Neri (2023) and Mimicry (2023) have shorter sort3/sort4 routines that use lookup
  tables, `sbb`/`adc` or SIMD. That is a different contest; see `records.md`.

## Files

Setup: `python3 -m venv .venv && .venv/bin/pip install -r requirements.txt` (needs clang for x86-64, as on any Mac with Xcode tools).

- `search.c`: the search. It starts from a correct program (a sorting network, or AlphaDev's own code via
  `from_alphadev.py`) and makes random edits, keeping edits that stay correct and get shorter (the method of
  the STOKE superoptimizer). Build: `clang -O3 -o search search.c`.
  Run: `MEM=2 ./search N SLOTS REGS SECONDS SEED -1 starts/ad8.txt` (`MEM=2` AlphaDev's rules, `MEM=1` memory operands).
- `best/`: the shortest verified programs, as search output (`.txt`) and as x86 assembly (`.s`).
- `starts/`: start programs. `runs/`: raw search logs.
- `records.md`: the published numbers and their sources.
- `page/`: the write-up page in the style of enhebai.com. `python3 page/build.py` draws its tables and charts from
  `bench/` data into `page/index.html`; `wrangler.jsonc` deploys it to tinysort.enhebai.com (`npx -y wrangler@4 deploy`).
- `bench/`: native check and timing on x86-64 Linux: `python3 bench/gen_sorts.py && gcc -O2 -Ibench -o b bench/bench.c bench/sorts.s bench/libcxx_clang.s bench/libcxx_sorts.c '-DLC(x)=lcg_##x' && ./b`.

## Credit

AlphaDev's routines (translated in `starts/ad*.txt`, verbatim inside `page/progs.json`) come from
[google-deepmind/alphadev](https://github.com/google-deepmind/alphadev), Copyright DeepMind,
Apache License 2.0.
