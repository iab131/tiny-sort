"""Combine several bench runs (separate processes) into one: per routine, the median over runs.

Usage: python3 combine.py run1.txt run2.txt ... > combined.txt
Throughput can jump between two levels from one process to the next, so one run is not enough.
Also prints, per routine, the lowest and highest run, to show that spread.
"""
import re, statistics, sys

runs = [open(f).read() for f in sys.argv[1:]]
checks = [l for l in runs[0].splitlines() if l.startswith("check ")]
assert all("WRONG" not in r and "CHECK FAILED" not in r for r in runs), "a routine failed the check"
vals = {}
for r in runs:
    for m in re.findall(r"^(\w+)\s+(-?\d+)\s+([\d.]+)\s+([\d.]+)$", r, re.M):
        vals.setdefault(m[0], (int(m[1]), [], []))[1].append(float(m[2]))
        vals[m[0]][2].append(float(m[3]))
print("\n".join(checks))
print(f"\nns per sort, median over {len(runs)} separate runs (lower is better)")
print(f"{'name':10s} {'instr':>5s} {'throughput':>10s} {'latency':>9s}   throughput range   latency range")
for k, (c, tp, la) in vals.items():
    print(f"{k:10s} {c:5d} {statistics.median(tp):10.3f} {statistics.median(la):9.3f}   "
          f"{min(tp):.2f}-{max(tp):.2f}   {min(la):.2f}-{max(la):.2f}")
