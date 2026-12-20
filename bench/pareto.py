"""List routines at least as fast as AlphaDev on throughput (within TOL) with the best latency, and vice versa.

Usage: python3 pareto.py bench_output.txt [tol=0.00] [top=8]
"""
import re, sys

t = open(sys.argv[1]).read()
tol = float(sys.argv[2]) if len(sys.argv) > 2 else 0.0
top = int(sys.argv[3]) if len(sys.argv) > 3 else 8
wrong = set(re.findall(r"^check (\w+) .*WRONG", t, re.M))
d = {m[0]: (int(m[1]), float(m[2]), float(m[3])) for m in re.findall(r"^(\w+)\s+(-?\d+)\s+([\d.]+)\s+([\d.]+)(?:\s.*)?$", t, re.M)
     if m[0] not in wrong}
for n in sorted({int(re.search(r"\d+$", k).group()) for k in d}):
    ad, lc = d.get(f"ad{n}"), d.get(f"lcc{n}")
    if not ad:
        continue
    mine = {k: v for k, v in d.items() if re.fullmatch(rf"[a-z]\d+_{n}|[ab]{n}", k)}
    r = {k: (v[0], v[1] / ad[1], v[2] / ad[2], v[1] / lc[1], v[2] / lc[2]) for k, v in mine.items()}
    both = sorted((x for x in r.items() if x[1][1] <= 1 + tol and x[1][2] <= 1 + tol), key=lambda x: x[1][1] + x[1][2])
    print(f"sort{n}: {len(both)} of {len(r)} at least as fast as AlphaDev on both (tolerance {tol:.0%})")
    for k, v in both[:top]:
        print(f"  {k:9s} {v[0]:3d} instr  vs AlphaDev {v[1]:.3f}/{v[2]:.3f}  vs libc++ {v[3]:.3f}/{v[4]:.3f}")
