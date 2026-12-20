# tiny-sort: shorter branchless x86 sorts than AlphaDev

In 2023 DeepMind's AlphaDev found short assembly routines that sort 3 to 8 integers, and the sort3 and sort5
routines went into LLVM's C++ standard library. This folder searches for shorter routines of the same kind.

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

## What we did not check

- **Speed.** Fewer instructions is not the same as faster. This Mac has an ARM chip and no x86 translator,
  so we could not time the programs. The memory-operand versions may be faster or slower on a real CPU.
- **Registers.** Some programs use more registers than AlphaDev's. Like AlphaDev's code, saving
  callee-saved registers (rbx, rbp, r12–r15) is left to the compiler and not counted.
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

## Credit

AlphaDev's routines (translated in `starts/ad*.txt`, verbatim inside `page/progs.json`) come from
[google-deepmind/alphadev](https://github.com/google-deepmind/alphadev), Copyright DeepMind,
Apache License 2.0.
