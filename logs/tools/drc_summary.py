# drc_summary.py <lyrdb> [<lyrdb> ...]: run 11 drc-final report: total and per rule; per rule the items with at least one
# placement inside slot 16's box and inside each custom pad's box (chip coordinates, um); fill / density rules listed
# separately (h-harness). The deep-mode report gives each item in the coordinates of its cell (<cell>), with the cell's
# placements in <cells>/<references> (parent, trans); every item is mapped to the top cell through all placement chains.
import re, sys, collections
import xml.etree.ElementTree as ET
import klayout.db as kdb
BOXES = {"slot_16": (375.76, 1755.65, 1650.03, 2168.36),
         "pad s16_an[1] (D2S)": (26.0, 1842.84, 376.0, 1918.16),
         "pad s16_an[0] (S2D)": (26.0, 2012.84, 376.0, 2088.16)}
DENSITY = re.compile(r"(density|^DCF|^DPF|^DM|^PL\.8|^M[1-5]\.4|^MT\.3|^MT30\.\d|^CO\.dens)", re.I)
num = re.compile(r"-?\d+(?:\.\d+)?")
roots = [ET.parse(f).getroot() for f in sys.argv[1:]]
top = roots[0].findtext("top-cell")
cat_desc = {c.findtext("name"): (c.findtext("description") or "") for root in roots for c in root.iter("category")}
refs = {}
for root in roots:
    for c in root.find("cells"):
        key = c.findtext("name") + (":" + c.findtext("variant") if c.findtext("variant") else "")
        refs.setdefault(key, [(r.findtext("parent"), kdb.DCplxTrans.from_s(r.findtext("trans")))
                                             for r in c.iter("ref")])
memo = {}
def to_top(cell):
    if cell == top: return [kdb.DCplxTrans()]
    if cell not in memo:
        memo[cell] = [pt * t for parent, t in refs.get(cell, []) for pt in to_top(parent)]
    return memo[cell]
counts, placed, inside = collections.Counter(), collections.Counter(), collections.defaultdict(collections.Counter)
unplaced = collections.Counter()
for it in (i for root in roots for i in root.iter("item")):
    cat = (it.findtext("category") or "").strip("'")
    counts[cat] += 1
    pts = []
    for v in it.iter("value"):
        nums = [float(n) for n in num.findall(v.text or "")]
        pts += list(zip(nums[0::2], nums[1::2]))
    trs = to_top(it.findtext("cell"))
    if not trs: unplaced[cat] += 1
    placed[cat] += len(trs)
    if not pts: continue
    lbox = kdb.DBox(min(p[0] for p in pts), min(p[1] for p in pts), max(p[0] for p in pts), max(p[1] for p in pts))
    for name, (bx0, by0, bx1, by1) in BOXES.items():
        if any((t * lbox).overlaps(kdb.DBox(bx0, by0, bx1, by1)) or (t * lbox).inside(kdb.DBox(bx0, by0, bx1, by1))
               for t in trs):
            inside[cat][name] += 1
total = sum(counts.values())
print(f"total violations: {total} items (as KLayout counts them, per cell) in {len(counts)} rules; "
      f"{sum(placed.values())} placements in the chip")
if unplaced: print("items whose cell has no placement chain to the top:", dict(unplaced))
for group, sel in (("design rules", lambda r: not DENSITY.search(r)), ("fill / density rules", lambda r: bool(DENSITY.search(r)))):
    rules = sorted((r for r in counts if sel(r)), key=lambda r: -counts[r])
    print(f"\n## {group}: {sum(counts[r] for r in rules)} items in {len(rules)} rules")
    for r in rules:
        ins = "; ".join(f"{k} {v}" for k, v in inside[r].items()) or "none in slot 16 / our pads"
        print(f"{counts[r]:7d} ({placed[r]:6d} placed)  {r:20s} {ins}   ({cat_desc.get(r, '')[:70]})")
print("\nitems by cell (top 15):")
cc = collections.Counter(i.findtext("cell") for root in roots for i in root.iter("item"))
for c, n in cc.most_common(15): print(f"{n:7d}  {c}")
