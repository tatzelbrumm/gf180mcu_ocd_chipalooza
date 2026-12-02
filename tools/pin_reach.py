# pin_reach.py <chip final gds> <run label>: for each core pin of the two slot 16 pads (label on 36/10 at the pad's core
# edge), the flattened chip net reached through Metal2 / Via2 / Metal3 from the pin, and whether it reaches slot_16's own
# metal (chip coordinates). Connectivity by KLayout's LayoutToNetlist on the whole chip, limited to these layers.
import sys, klayout.db as k
ly = k.Layout(); ly.read(sys.argv[1]); top = ly.top_cell(); dbu = ly.dbu
def flat(cellname, ld):
    c = ly.cell(cellname); li = ly.find_layer(*ld); out = k.Region()
    it = top.begin_instances_rec(); it.targets = [c.cell_index()]
    while not it.at_end():
        out += k.Region(c.begin_shapes_rec(li)).transformed(it.trans() * it.inst_trans()); it.next()
    out.merge(); return out
# chip metal in a window around the pads and the slot's west edge
win = k.Region(k.DBox(340, 1790, 420, 2140).to_itype(dbu))
def chip(ld):
    r = k.Region(top.begin_shapes_rec_touching(ly.find_layer(*ld), win.bbox())); r.merge(); return r & win
m2, v2, m3 = chip((36, 0)), chip((38, 0)), chip((42, 0))
slot2, slot3 = flat("slot_16", (36, 0)), flat("slot_16", (42, 0))
for pad in ["gf180mcu_IOPadSingle2Diff", "gf180mcu_IOPadDiff2Single"]:
    c = ly.cell(pad); li = ly.find_layer(36, 10)
    it = top.begin_instances_rec(); it.targets = [c.cell_index()]; it.next() if False else None
    t = it.trans() * it.inst_trans(); padbox = k.Region(c.bbox().transformed(t))
    for s in c.shapes(li).each():
        if not s.is_text() or s.text.y < 349 / dbu: continue
        p = k.Region(k.Box(s.text.x - 5, s.text.y - 5, s.text.x + 5, s.text.y + 5).transformed(t))
        seed = m2.interacting(p)
        # grow the net: m2 -> v2 -> m3 -> v2 -> m2 ..., 6 rounds
        n2, n3 = seed, k.Region()
        for _ in range(6):
            vv = v2.interacting(n2); n3 = m3.interacting(vv) + m3.interacting(n3); n3.merge()
            vv = v2.interacting(n3); n2 = m2.interacting(vv) + n2; n2.merge()
        hit = (not n2.interacting(slot2 - padbox).is_empty()) or (not n3.interacting(slot3 - padbox).is_empty())
        outside = (n2 + n3 - padbox).area() * dbu * dbu
        print(f"{sys.argv[2]} {pad} {s.text_string}: reaches slot_16 metal: {'YES' if hit else 'no'}; net metal outside the pad {outside:.2f} um2")
