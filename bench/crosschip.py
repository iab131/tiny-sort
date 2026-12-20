"""For each routine: its worst ratio over all chips, vs AlphaDev (adN) and vs libc++ built by clang (lccN).

Usage: python3 crosschip.py final/*/combined.txt
A worst ratio below 1.00 means faster than that baseline on every chip.
"""
import re, sys

chips = {}
for f in sys.argv[1:]:
    t = open(f).read()
    chips[f] = {m[0]: (int(m[1]), float(m[2]), float(m[3])) for m in re.findall(r"^(\w+)\s+(-?\d+)\s+([\d.]+)\s+([\d.]+)(?:\s.*)?$", t, re.M)}
names = next(iter(chips.values())).keys()
print(f"Worst over {len(chips)} chips, throughput / latency (below 1.00 = faster everywhere)\n")
print("| routine | instr | vs AlphaDev | vs libc++ (clang) |\n|---|---|---|---|")
for k in names:
    n = re.search(r"\d+$", k).group()
    if k.startswith(("ad", "lc")):
        continue
    w = lambda base: tuple(max(c[k][i] / c[base + n][i] for c in chips.values()) for i in (1, 2))
    a, l = w("ad"), w("lcc")
    print(f"| {k} | {chips[next(iter(chips))][k][0]} | {a[0]:.3f} / {a[1]:.3f} | {l[0]:.3f} / {l[1]:.3f} |")
