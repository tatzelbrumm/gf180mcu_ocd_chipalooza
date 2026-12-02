# pad_place.py <chip.gds[.gz]> <cell>...: where each named pad cell sits in the chip (top-cell coordinates, um), with
# its flattened geometry bbox and the cells whose instances overlap that bbox (h-harness, run 8)
import sys, klayout.db as k
ly = k.Layout(); ly.read(sys.argv[1]); top = ly.top_cell()
for name in sys.argv[2:]:
    c = ly.cell(name)
    if c is None: print(name, "NOT FOUND"); continue
    it = top.begin_instances_rec(); it.targets = [c.cell_index()]
    while not it.at_end():
        t = it.trans() * it.inst_trans()
        bb = c.dbbox().transformed(it.dtrans() * it.inst_dtrans())
        over = set()
        for inst in it.cell().each_overlapping_inst(bb.transformed((it.dtrans()).inverted()).enlarged(-0.5, -0.5)):
            if inst.cell.name != name: over.add(inst.cell.name)
        print(f"{name}: placed bbox {bb} in {it.cell().name}; overlapping instances: {sorted(over)}")
        it.next()
