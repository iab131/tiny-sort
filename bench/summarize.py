"""Summarize results/*.txt: time per sort of ours vs AlphaDev, as a percent change."""
import glob, os, re

here = os.path.dirname(os.path.abspath(__file__))
rows = {}
for f in sorted(glob.glob(os.path.join(here, "results", "*.txt"))):
    t = open(f).read()
    cpu = [c.strip() for c in re.findall(r"model name\s*(?:#011)?:?\s*(.+)", t) if "/proc" not in c][0]
    rows[f"{os.path.basename(f)[:-4]} ({cpu})"] = {m[0]: (float(m[2]), float(m[3])) for m in
                                                   re.findall(r"^(\w+)\s+(\d+)\s+([\d.]+)\s+([\d.]+)$", t, re.M)}


def table(prefix, ns):
    print("| Machine | " + " | ".join(f"sort{n}" for n in ns) + " |")
    print("|---" * (len(ns) + 1) + "|")
    for name, d in rows.items():
        cells = [" / ".join(f"{(x / y - 1) * 100:+.0f}%" for x, y in zip(d[f"{prefix}{n}"], d[f"ad{n}"])) for n in ns]
        print(f"| {name} | " + " | ".join(cells) + " |")


print("Time per sort, ours vs AlphaDev: throughput / latency. Minus means ours is faster.\n")
print("Ours under AlphaDev's rules:\n")
table("a", range(4, 9))
print("\nOurs with cmp/cmov reading memory:\n")
table("b", range(3, 9))
