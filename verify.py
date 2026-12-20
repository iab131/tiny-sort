"""Turn a found program into real x86-64 code and test it in the Unicorn emulator.

Usage: python verify.py N program.txt   (program lines: mov/cmp/cmovCC rA rB, as search.c prints)
Writes program.s (AT&T asm, the same style as AlphaDev's sort functions) and checks:
every input with values 0..N-1 (all orderings, with ties), and random full-range ints,
with random junk in the unused registers.
"""
import functools, itertools, random, subprocess, sys, tempfile, os

try:  # the emulator is only needed for check(); to_asm() runs without it
    from unicorn import Uc, UC_ARCH_X86, UC_MODE_64
    from unicorn.x86_const import *
except ImportError:
    pass

REGS = ["eax", "ecx", "edx", "esi", "r8d", "r9d", "r10d", "r11d", "ebx", "ebp", "r12d", "r13d", "r14d", "r15d"]
UREG = lambda: [UC_X86_REG_RAX, UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_RSI,
        UC_X86_REG_R8, UC_X86_REG_R9, UC_X86_REG_R10, UC_X86_REG_R11, UC_X86_REG_RBX,
        UC_X86_REG_RBP, UC_X86_REG_R12, UC_X86_REG_R13, UC_X86_REG_R14, UC_X86_REG_R15]


@functools.lru_cache(None)
def patterns(n):
    """Every tie pattern: tuples whose values are exactly 0..k for some k. mov/cmp/cmov only see
    the order of the inputs, so passing all of these proves the program correct for every input."""
    return [t for t in itertools.product(range(n), repeat=n) if set(t) == set(range(max(t) + 1))]


def to_asm(n, lines):
    prog = [l.split() for l in lines if l.strip() and l.split()[0] != "END"]
    mem = any(b[0] == "m" for _, _, b in prog)  # memory-operand mode: no preloads
    loads = [] if mem else [f"mov {4*i}(%rdi), %{REGS[i]}" for i in range(n)]
    # a slot may be overwritten only after the last instruction that reads it
    last = {int(b[1:]): k for k, (_, _, b) in enumerate(prog) if b[0] == "m"}
    # simulate symbolically on the sorted-rank tests to find where each output first appears
    tests = patterns(n)
    vals = {r: [t[r] if r < n and not mem else 10**9 + r for t in tests] for r in range(len(REGS))}
    want = [[sorted(t)[o] for t in tests] for o in range(n)]
    flags = [None] * len(tests)
    out, stored = list(loads), set()

    def tap(k):
        for o in range(n):
            if o in stored or last.get(o, -1) >= k:
                continue
            for r, v in vals.items():
                if v == want[o]:
                    out.append(f"mov %{REGS[r]}, {4*o}(%rdi)")
                    stored.add(o)
                    break
    tap(0)
    for k, (op, a, b) in enumerate(prog, 1):
        a, src = int(a[1:]), b
        if src[0] == "m":
            bv, bs = [t[int(src[1:])] for t in tests], f"{4*int(src[1:])}(%rdi)"
        else:
            bv, bs = vals[int(src[1:])], f"%{REGS[int(src[1:])]}"
        if op == "mov":
            vals[a] = list(bv); out.append(f"mov {bs}, %{REGS[a]}")
        elif op == "cmp":  # sign(rA - B): AT&T "cmp B, rA"
            flags = [(x > y) - (x < y) for x, y in zip(vals[a], bv)]
            out.append(f"cmp {bs}, %{REGS[a]}")
        else:
            c = op[4:]
            f = {"l": lambda s: s < 0, "le": lambda s: s <= 0, "g": lambda s: s > 0,
                 "ge": lambda s: s >= 0, "e": lambda s: s == 0, "ne": lambda s: s != 0}[c]
            # before any cmp the flags are junk, so the result is junk too (a correct program never uses it)
            vals[a] = [10**9 + 99 if s is None else y if f(s) else x for x, y, s in zip(vals[a], bv, flags)]
            out.append(f"cmov{c} {bs}, %{REGS[a]}")
        tap(k)
    assert len(stored) == n, f"outputs never produced: {set(range(n)) - stored}"
    return out


def assemble(asm):
    d = tempfile.mkdtemp()
    s, o = os.path.join(d, "x.s"), os.path.join(d, "x.o")
    open(s, "w").write(".text\n.globl _f\n_f:\n" + "\n".join(asm) + "\nret\n")
    subprocess.run(["clang", "-arch", "x86_64", "-c", s, "-o", o], check=True)
    hexdump = subprocess.run(["otool", "-tX", o], capture_output=True, text=True, check=True).stdout
    code = bytes(int(b, 16) for line in hexdump.splitlines() for b in line.split()[1:])
    return code[:-1]  # drop ret: emulation stops at the end address


def check(n, code, rounds=20000):
    mu = Uc(UC_ARCH_X86, UC_MODE_64)
    CODE, BUF = 0x10000, 0x20000
    mu.mem_map(CODE, 0x1000); mu.mem_map(BUF, 0x1000)
    mu.mem_write(CODE, code)
    rng = random.Random(1)
    full = [list(t) for t in patterns(n)]
    edge = [-2**31, -1, 0, 1, 2**31 - 1]
    rand = [[rng.choice(edge) if rng.random() < 0.3 else rng.randint(-2**31, 2**31 - 1) for _ in range(n)]
            for _ in range(rounds)]
    for t in full + rand:
        mu.mem_write(BUF, b"".join(x.to_bytes(4, "little", signed=True) for x in t))
        for r in UREG():
            mu.reg_write(r, rng.getrandbits(64))
        mu.reg_write(UC_X86_REG_RDI, BUF)
        mu.emu_start(CODE, CODE + len(code))
        got = [int.from_bytes(mu.mem_read(BUF + 4 * i, 4), "little", signed=True) for i in range(n)]
        if got != sorted(t):
            return f"WRONG on {t}: got {got}"
    return f"OK on {len(full)} tie patterns + {rounds} random inputs"


if __name__ == "__main__":
    n, path = int(sys.argv[1]), sys.argv[2]
    asm = to_asm(n, open(path).read().splitlines())
    open(os.path.splitext(path)[0] + ".s", "w").write("\n".join(asm) + "\n")
    print("\n".join(asm))
    memcmp = any("(%rdi)" in x and not x.startswith("mov") for x in asm)
    print(f"instructions: {len(asm)}  rule set: {'B (cmp/cmov read memory)' if memcmp else 'A (AlphaDev rules)'}")
    print(check(n, assemble(asm)))
