#!/usr/bin/env python3
"""aplus.py <run_lvs_ocd_chipalooza.sh> <pad spice> ...: option A+ (run 12, h-harness, scratch only): read the slot 16
pads' spice (from the delivered package) into circuit2 before the housekeeping netlists, as run 11 item 8."""
import sys
p, pads = sys.argv[1], sys.argv[2:]
s = open(p).read()
anchor = "# housekeeping_top must be read"
assert s.count(anchor) == 1, "anchor"
add = "# A+ (h-harness run 12, scratch only): the slot 16 pads' spice of gf180_cm_slot16 914eea3\n" + \
      "".join(f"readnet spice {x} \\$circuit2\n" for x in pads) + "\n"
open(p, "w").write(s.replace(anchor, add + anchor))
