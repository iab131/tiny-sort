"""Write sorts.s (one x86-64 function per routine) and sorts.h from page/progs.json.

Every function saves and restores the callee-saved registers it uses (push/pop), the same rule for
AlphaDev's routines and ours, so the timing compares like with like. Linux / System V names.
"""
import json, os, re

here = os.path.dirname(os.path.abspath(__file__))
progs = json.load(open(os.path.join(here, "..", "page", "progs.json")))
SAVED = ["rbx", "rbp", "r12", "r13", "r14", "r15"]
asm, names = [".text"], []
for key in sorted(progs, key=lambda k: (k[-1], k)):
    body = progs[key]
    used = set(re.findall(r"%(\w+)", " ".join(body)))
    full = {("r" + u[1:] if u in ("ebx", "ebp") else u.rstrip("d")) for u in used}  # ebx -> rbx, r12d -> r12
    save = [r for r in SAVED if r in full]
    name = f"sort_{key}"
    names.append((name, int(key[-1]), len(body)))
    asm += [f".globl {name}", f"{name}:"] + [f"  push %{r}" for r in save] + ["  " + l for l in body]
    asm += [f"  pop %{r}" for r in reversed(save)] + ["  ret", ""]
asm.append(".section .note.GNU-stack,\"\",@progbits")
open(os.path.join(here, "sorts.s"), "w").write("\n".join(asm) + "\n")
h = [f"void {n}(int *);" for n, _, _ in names]
h.append("static struct { const char *name; void (*f)(int *); int n, count; } SORTS[] = {")
h += [f'  {{"{n[5:]}", {n}, {k}, {c}}},' for n, k, c in names]
h.append("};")
open(os.path.join(here, "sorts.h"), "w").write("\n".join(h) + "\n")
print(f"{len(names)} routines")
