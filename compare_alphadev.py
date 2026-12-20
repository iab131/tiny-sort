"""Count and check AlphaDev's published Sort3..Sort8 with the same checker as ours.

Usage: python compare_alphadev.py path/to/sort_functions_test.cc
(the file is github.com/google-deepmind/alphadev/blob/main/sort_functions_test.cc)
"""
import re, sys
import verify

src = open(sys.argv[1]).read()
for n in range(3, 9):
    body = src.split(f"void Sort{n}AlphaDev(int* buffer) {{")[1].split("\n}")[0]
    lines = [l.replace("\\n", "").replace("%%", "%").replace("(%0)", "(%rdi)").strip()
             for l in re.findall(r'"([^"]*)"', body)]
    asm = [a for a in lines if re.match(r"^(mov|cmp|cmov)", a)]
    regs = set(re.findall(r"%(\w+)", " ".join(asm))) - {"rdi"}
    memops = sum("(%rdi)" in a and not a.startswith("mov") for a in asm)
    print(f"Sort{n}AlphaDev: {len(asm)} instructions, {len(regs)} registers, "
          f"{memops} cmp/cmov reading memory | {verify.check(n, verify.assemble(asm), rounds=3000)}")
