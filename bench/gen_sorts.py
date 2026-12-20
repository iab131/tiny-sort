"""Write sorts.s (one x86-64 function per routine) and sorts.h (the table bench.c times).

Usage: python3 gen_sorts.py [pool.json [outdir]]
pool.json maps a name to its AT&T asm lines; default is ../page/progs.json (AlphaDev's and ours).
Every function saves and restores the callee-saved registers it uses (push/pop), the same rule for
every routine, so the timing compares like with like. Linux / System V names. The table also lists
libc++'s own small sorts (libcxx_sorts.c), built by clang (lcc) and by gcc (lcg), as baselines.
"""
import json, os, re, sys

here = os.path.dirname(os.path.abspath(__file__))
src = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, "..", "page", "progs.json")
out = sys.argv[2] if len(sys.argv) > 2 else here
progs = json.load(open(src))
SAVED = ["rbx", "rbp", "r12", "r13", "r14", "r15"]
asm, names = [".text"], []
for key in sorted(progs, key=lambda k: (int(re.search(r"\d+$", k).group()), k)):
    body = progs[key]
    used = set(re.findall(r"%(\w+)", " ".join(body)))
    full = {("r" + u[1:] if u in ("ebx", "ebp") else u.rstrip("d")) for u in used}  # ebx -> rbx, r12d -> r12
    save = [r for r in SAVED if r in full]
    name = f"sort_{key}"
    names.append((name, int(re.search(r"\d+$", key).group()), len(body)))
    asm += [f".globl {name}", f"{name}:"] + [f"  push %{r}" for r in save] + ["  " + l for l in body]
    asm += [f"  pop %{r}" for r in reversed(save)] + ["  ret", ""]
asm.append(".section .note.GNU-stack,\"\",@progbits")
open(os.path.join(out, "sorts.s"), "w").write("\n".join(asm) + "\n")
for lib in ("lcc", "lcg"):
    names += [(f"{lib}_sort{n}", n, 0) for n in (3, 4, 5)]
h = [f"void {n}(int *);" for n, _, _ in names]
h.append("static struct { const char *name; void (*f)(int *); int n, count; } SORTS[] = {")
h += [f'  {{"{n.replace("sort_", "").replace("_sort", "")}", {n}, {k}, {c}}},' for n, k, c in names]
h.append("};")
open(os.path.join(out, "sorts.h"), "w").write("\n".join(h) + "\n")
print(f"{len(names)} routines")
