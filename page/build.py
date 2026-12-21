"""Build page/index.html from page/template.html: the count table and the two speed charts are drawn as
text from the measured data, and the routines (progs.json) are inlined for the step-through panel.

Usage: python3 page/build.py   (then deploy with: npx -y wrangler@4 deploy)
"""
import json, os, re

here = os.path.dirname(os.path.abspath(__file__))
root = os.path.join(here, "..")
progs = json.load(open(os.path.join(here, "progs.json")))
CPUS = [("gcp-c2d", "AMD Zen 3"), ("oracle-epyc9j14", "AMD Zen 4"), ("gcp-c4", "Xeon 8581C"), ("gcp-n2", "Xeon (n2)")]
FAST = {3: "p5623_3", 4: "p6117_4", 5: "p4098_5"}  # the speed-search finalists that did best across chips
HALF = 12  # characters each side of the line; one # is 1%


def timings(path):
    """name -> (throughput ns, latency ns) from a bench or combine.py output."""
    t = open(path).read()
    return {m[0]: (float(m[2]), float(m[3])) for m in re.findall(r"^(\w+)\s+(-?\d+)\s+([\d.]+)\s+([\d.]+)", t, re.M)}


def bar(v):
    """A diverging bar: faster grows left of the line in teal, slower grows right in red."""
    k = min(HALF, round(abs(v)))
    left = " " * HALF if v >= 0 else " " * (HALF - k) + f'<span class="t">{"#" * k}</span>'
    right = " " * HALF if v <= 0 else f'<span class="r">{"#" * k}</span>' + " " * (HALF - k)
    p = round(v)
    return f'{left}|{right}  {"+" if p > 0 else "-" if p < 0 else " "}{abs(p)}%'


def axis(pad):
    """The header line over a chart: which side of the line is faster."""
    return " " * pad + "&lt;- faster".rjust(HALF + 3) + "|" + "slower -&gt;"


def table_counts():
    out = [f'{"numbers":<9}{"alphadev":>10}{"mine":>8}{"mine + memory reads":>24}']
    for n in range(3, 9):
        ad = len(progs[f"ad{n}"])
        a = len(progs.get(f"a{n}", progs[f"ad{n}"]))  # no saved sort3 under these rules: it ties at 17
        b = len(progs[f"b{n}"])
        cell = lambda x, w: f'<span class="a">{x:>{w}}</span>' if x < ad else f"{x:>{w}}"
        out.append(f"{n:>4}     {ad:>10}{cell(a, 8)}{cell(b, 24)}")
    return "\n".join(out)


def chart_short():
    data = {c: timings(os.path.join(root, "bench", "results", c + ".txt")) for c, _ in CPUS}
    out = [axis(16)]
    for n in (6, 7, 8):
        out.append(f"\nsort of {n}   {len(progs[f'a{n}'])} vs {len(progs[f'ad{n}'])} instructions")
        for c, label in CPUS:
            v = (data[c][f"a{n}"][0] / data[c][f"ad{n}"][0] - 1) * 100
            out.append(f'  <span class="d">{label:<14}</span>{bar(v)}')
    return "\n".join(out)


def chart_speed():
    data = {c: timings(os.path.join(root, "bench", "final", c, "combined.txt")) for c, _ in CPUS}
    final = json.load(open(os.path.join(root, "bench", "final", "final.json")))
    out = [axis(27)]
    for n in (3, 4, 5):
        out.append(f"\nsort of {n}   mine {len(final[FAST[n]])}, alphadev {len(progs[f'ad{n}'])} instructions")
        for c, label in CPUS:
            mine, ad = data[c][FAST[n]], data[c][f"ad{n}"]
            lat, tput = (mine[1] / ad[1] - 1) * 100, (mine[0] / ad[0] - 1) * 100
            out.append(f'  <span class="d">{label:<14}{"latency":<11}</span>{bar(lat)}')
            out.append(f'  <span class="d">{"":<14}{"throughput":<11}</span>{bar(tput)}')
    return "\n".join(out)


html = open(os.path.join(here, "template.html")).read()
for key, text in (("TABLE_COUNTS", table_counts()), ("CHART_SHORT", chart_short()), ("CHART_SPEED", chart_speed())):
    assert html.count(f"<!--{key}-->") == 1, key
    html = html.replace(f"<!--{key}-->", text)
html = html.replace("/*PROGS*/", json.dumps(progs))
open(os.path.join(here, "index.html"), "w").write(html)
print("wrote page/index.html")
