"""Build page/index.html from page/template.html: the count table and the two speed tables are drawn as
boxed text from the measured data, and the routines (progs.json) are inlined for the step-through panel.

Usage: python3 page/build.py   (then deploy with: npx -y wrangler@4 deploy)
"""
import json, os, re

here = os.path.dirname(os.path.abspath(__file__))
root = os.path.join(here, "..")
progs = json.load(open(os.path.join(here, "progs.json")))
CPUS = [("gcp-c2d", "AMD Zen 3"), ("oracle-epyc9j14", "AMD Zen 4"), ("gcp-c4", "Xeon 8581C"), ("gcp-n2", "Xeon (n2)")]
FAST = {3: "p5623_3", 4: "p6117_4", 5: "p4098_5"}  # the speed-search finalists that did best across chips


def timings(path):
    """name -> (throughput ns, latency ns) from a bench or combine.py output."""
    t = open(path).read()
    return {m[0]: (float(m[2]), float(m[3])) for m in re.findall(r"^(\w+)\s+(-?\d+)\s+([\d.]+)\s+([\d.]+)", t, re.M)}


def box(widths, rows):
    """A text table with box lines. rows: lists of cells, or "-" for a separator line.
    A cell is text, or (text, css class or None, "<" / ">" / "^" alignment)."""
    line = lambda l, m, r: '<span class="d">' + l + m.join("─" * (w + 2) for w in widths) + r + "</span>"
    bar = '<span class="d">│</span>'
    out = [line("┌", "┬", "┐")]
    for row in rows:
        if row == "-":
            out.append(line("├", "┼", "┤"))
            continue
        cells = []
        for w, c in zip(widths, row):
            text, cls, align = (c, None, "<") if isinstance(c, str) else c
            padded = f"{text:{align}{w}}"
            cells.append(f' <span class="{cls}">{padded}</span> ' if cls else f" {padded} ")
        out.append(bar + bar.join(cells) + bar)
    out.append(line("└", "┴", "┘"))
    return "\n".join(out)


def change(v):
    """A percent change as a coloured cell: green when faster (negative), red when slower."""
    p = round(v)
    return (f"{'+' if p > 0 else '-' if p < 0 else ''}{abs(p)}%", "t" if p < 0 else "r" if p > 0 else "d", ">")


def table_counts():
    rows = [[("numbers", None, "^"), ("alphadev", None, ">"), ("mine", None, ">"), ("mine, memory reads", None, ">")], "-"]
    for n in range(3, 9):
        ad = len(progs[f"ad{n}"])
        a = len(progs.get(f"a{n}", progs[f"ad{n}"]))  # no saved sort3 under these rules: it ties at 17
        b = len(progs[f"b{n}"])
        cell = lambda x: (str(x), "a" if x < ad else None, ">")
        rows.append([(str(n), None, "^"), (str(ad), None, ">"), cell(a), cell(b)])
    return box([7, 8, 4, 18], rows)


def grouped(sizes, label, cols, value):
    """Rows of size | CPU | values: one group per size, its instruction counts under its name."""
    rows = [["size", "cpu"] + [(c, None, ">") for c in cols], "-"]
    for gi, n in enumerate(sizes):
        if gi:
            rows.append("-")
        for ri, (c, cpu) in enumerate(CPUS):
            first = (f"sort of {n}", "a", "<") if ri == 0 else (label(n), "d", "<") if ri == 1 else ""
            rows.append([first, cpu] + [change(v) for v in value(n, c)])
    return box([9, 10] + [max(6, len(c)) for c in cols], rows)


def chart_short():
    data = {c: timings(os.path.join(root, "bench", "results", c + ".txt")) for c, _ in CPUS}
    return grouped((6, 7, 8), lambda n: f"{len(progs[f'a{n}'])} vs {len(progs[f'ad{n}'])}", ["throughput"],
                   lambda n, c: [(data[c][f"a{n}"][0] / data[c][f"ad{n}"][0] - 1) * 100])


def chart_speed():
    data = {c: timings(os.path.join(root, "bench", "final", c, "combined.txt")) for c, _ in CPUS}
    final = json.load(open(os.path.join(root, "bench", "final", "final.json")))
    pick = lambda n, c, i: (data[c][FAST[n]][i] / data[c][f"ad{n}"][i] - 1) * 100
    return grouped((3, 4, 5), lambda n: f"{len(final[FAST[n]])} vs {len(progs[f'ad{n}'])}", ["latency", "throughput"],
                   lambda n, c: [pick(n, c, 1), pick(n, c, 0)])


html = open(os.path.join(here, "template.html")).read()
for key, text in (("TABLE_COUNTS", table_counts()), ("CHART_SHORT", chart_short()), ("CHART_SPEED", chart_speed())):
    assert html.count(f"<!--{key}-->") == 1, key
    html = html.replace(f"<!--{key}-->", text)
html = html.replace("/*PROGS*/", json.dumps(progs))
open(os.path.join(here, "index.html"), "w").write(html)
print("wrote page/index.html")
