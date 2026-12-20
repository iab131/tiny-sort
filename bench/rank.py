"""Rank bench output: time of each routine relative to AlphaDev's (adN) and libc++'s (lccN), same run.

Usage: python3 rank.py bench_output.txt [top]
Score = mean of throughput and latency ratios vs AlphaDev; below 1.00 means faster than AlphaDev.
"""
import re, sys

t = open(sys.argv[1]).read()
top = int(sys.argv[2]) if len(sys.argv) > 2 else 15
wrong = set(re.findall(r"^check (\w+) .*WRONG", t, re.M))  # failed the native check: never ranked
if wrong:
    print(f"{len(wrong)} routines failed the native check and are left out")
d = {m[0]: (int(m[1]), float(m[2]), float(m[3])) for m in re.findall(r"^(\w+)\s+(-?\d+)\s+([\d.]+)\s+([\d.]+)(?:\s.*)?$", t, re.M)
     if m[0] not in wrong}
for n in sorted({int(re.search(r"\d+$", k).group()) for k in d}):
    ad, lc = d.get(f"ad{n}"), d.get(f"lcc{n}")
    if not ad:
        continue
    rows = sorted(((v[1] / ad[1] + v[2] / ad[2]) / 2, k, v) for k, v in d.items() if re.search(rf"\D{n}$|^\w+_{n}$", k))
    print(f"sort{n}: AlphaDev {ad[1]:.3f}/{ad[2]:.3f} ns, libc++ clang {lc[1]:.3f}/{lc[2]:.3f} ns (throughput/latency)")
    for s, k, v in rows[:top]:
        print(f"  {k:10s} {v[0]:3d} instr  {v[1]:.3f}/{v[2]:.3f} ns  vs AlphaDev {v[1]/ad[1]:.3f}/{v[2]/ad[2]:.3f}  vs libc++ {v[1]/lc[1]:.3f}/{v[2]/lc[2]:.3f}")
