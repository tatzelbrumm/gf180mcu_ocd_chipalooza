# lyrdb_merge.py <out.lyrdb> <in.lyrdb> ...: one KLayout report from the run 11 drc-final pieces (h-harness): the first
# file's header, the union of categories (by name) and cells (by name and variant), all items concatenated (items name their category and cell)
import sys, xml.etree.ElementTree as ET
out, ins = sys.argv[1], sys.argv[2:]
trees = [ET.parse(f) for f in ins]
base = trees[0].getroot()
for tag in ("categories", "cells", "items"):
    dst = base.find(tag)
    key = lambda e: (e.findtext("name"), e.findtext("variant") or "")   # cells: name + variant (e.g. AH_ring_osc_dly_p:m90)
    seen = {key(e) for e in dst} if tag != "items" else None
    for t in trees[1:]:
        for e in t.getroot().find(tag):
            if seen is not None:
                if key(e) in seen: continue
                seen.add(key(e))
            dst.append(e)
base.find("description").text = f"run 11 drc-final, merged from {len(ins)} pieces (-rd decks=...)"
ET.ElementTree(base).write(out, encoding="utf-8", xml_declaration=True)
print(out, "items", len(base.find("items")), "categories", len(base.find("categories")))
