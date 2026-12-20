"""Translate AlphaDev's SortN asm into search.c's program format, to use as a start program.

Usage: python from_alphadev.py sort_functions_test.cc N > start.txt
Each x86 register keeps one number; loads become "mov rX mk"; stores are dropped (search.c and
verify.py find where to store). AlphaDev never loads a slot after storing to it, so loads read inputs.
Run the result with MEM=2 (rule set A: only mov may read memory).
"""
import re, sys

src, n = open(sys.argv[1]).read(), int(sys.argv[2])
body = src.split(f"void Sort{n}AlphaDev(int* buffer) {{")[1].split("\n}")[0]
lines = [l.replace("\\n", "").replace("%%", "%").strip() for l in re.findall(r'"([^"]*)"', body)]
names = {}


def reg(x):
    return names.setdefault(x.lstrip("%"), len(names))


for a in lines:
    if not re.match(r"^(mov|cmp|cmov)", a):
        continue
    op, rest = a.split(None, 1)
    s, d = [x.strip() for x in rest.split(",")]  # AT&T: op src, dst
    if "(%0)" in d:
        continue  # store
    m = re.match(r"(0x[0-9a-f]+|\d*)\(%0\)", s)
    if m:
        assert op == "mov"
        print(f"mov r{reg(d)} m{int(m.group(1) or '0', 0) // 4}")
    else:  # AT&T "cmp S, D" is our "cmp rD rS": both mean flags of D - S
        print(f"{op} r{reg(d)} r{reg(s)}")
print(f"registers used: {len(names)}", file=sys.stderr)
