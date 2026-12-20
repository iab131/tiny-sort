"""Turn search output (CAND/FOUND blocks) for one N into pool.json for gen_sorts.py.

Usage: python3 pool.py N out/pool.json search_output.txt...   (env CAP=k: a random k blocks per file)
Adds AlphaDev's routine (adN) and our shortest ones (aN, bN) from page/progs.json as yardsticks.
"""
import json, os, random, re, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
import verify

n, out, files = int(sys.argv[1]), sys.argv[2], sys.argv[3:]
progs = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "page", "progs.json")))
pool = {k: v for k, v in progs.items() if k[-1] == str(n)}
seen = {tuple(v) for v in pool.values()}
skipped = 0
for f in files:
    blocks = re.findall(r"^(?:CAND|FOUND) [^\n]*\n(.*?)^END$", open(f).read(), re.M | re.S)
    cap = int(os.environ.get("CAP", "0")) or len(blocks)
    for block in random.Random(0).sample(blocks, min(cap, len(blocks))):
        try:
            # stderr's last status line can land inside a block; keep instruction lines only
            lines = [l for l in block.splitlines() if re.fullmatch(r"(mov|cmp|cmov\w+) r\d+ [rm]\d+", l)]
            asm = tuple(verify.to_asm(n, lines))
        except AssertionError:  # a store would land before the last read of its slot: not valid on a real CPU
            skipped += 1
            continue
        if asm not in seen:
            seen.add(asm)
            pool[f"c{len(pool)}_{n}"] = list(asm)
json.dump(pool, open(out, "w"))
print(f"{len(pool)} routines in pool, {skipped} skipped")
