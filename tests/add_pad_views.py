#!/usr/bin/env python3 -I
# SPDX-License-Identifier: Apache-2.0
"""Put GDS, LEF and SPICE of ALL 21 pad cells of the repository RTimothyEdwards/gf180mcu_ocd_io (a checkout you name; the
5-metal-layer variants *_5lm) into an overlay of the PDK, so that the four pads asig_3p3, asig_3p3_minesd, asig_5p0_minesd and
asig_noesd (not in the open_pdks e7a6777 install) have all three views:
  gds/gf180mcu_ocd_io.gds   rebuilt: the 21 cells/<pad>/*_5lm.gds.gz merged (a cell name seen twice is checked to be identical)
  lef/gf180mcu_ocd_io.lef   rebuilt: the 21 cells/<pad>/*_5lm.lef macros
  spice/gf180mcu_ocd_io.spice  the installed file with the subcircuits of the four new pads (netlist/schematic/*.spice) appended
usage: add_pad_views.py <overlay PDK_ROOT> <gf180mcu_ocd_io checkout>      (overlay lib dir must be a real dir with symlinked parts)"""
import sys, os, glob, re, shutil, subprocess
import klayout.db as db
root, up = sys.argv[1], sys.argv[2]
lib = os.path.join(root, "gf180mcuD/libs.ref/gf180mcu_ocd_io")
NEW = ["asig_3p3", "asig_3p3_minesd", "asig_5p0_minesd", "asig_noesd"]
def own(sub):                       # replace the symlink to the installed dir by a real dir
    d = os.path.join(lib, sub)
    real = os.path.realpath(d)
    if os.path.islink(d): os.unlink(d); os.mkdir(d)
    return d, real
# --- GDS
d, real = own("gds")
cells = sorted(glob.glob(f"{up}/cells/*/*_5lm.gds.gz"))
out = db.Layout(); out.dbu = 0.001
opt = db.LoadLayoutOptions(); opt.cell_conflict_resolution = db.LoadLayoutOptions.CellConflictResolution.SkipNewCell
mism = 0
for f in cells:
    l = db.Layout(); l.read(f)
    for c in l.each_cell():                       # a cell name that is already in 'out' must have identical geometry
        if out.has_cell(c.name):
            for li in l.layer_indexes():
                i = l.get_info(li); lj = out.find_layer(i)
                a = db.Region(c.begin_shapes_rec(li)); b = db.Region(out.cell(c.name).begin_shapes_rec(lj)) if lj is not None else db.Region()
                if (a ^ b).area(): mism += 1; print("DIFFERENT duplicate cell", c.name, "layer", i, "in", f)
    out.read(f, opt)
out.write(os.path.join(d, "gf180mcu_ocd_io.gds"))
print(f"gds: {len(cells)} files, {out.cells()} cells, duplicate-name mismatches: {mism}")
# --- LEF
d, real = own("lef")
hdr = None; macros = []
for f in sorted(glob.glob(f"{up}/cells/*/*_5lm.lef")):
    t = open(f).read()
    m = re.search(r"^MACRO .*?^END \S+\n", t, re.S | re.M)
    hdr = hdr or t[:m.start()]; macros.append(m.group(0))
open(os.path.join(d, "gf180mcu_ocd_io.lef"), "w").write(hdr + "".join(macros) + "\nEND LIBRARY\n")
print("lef:", len(macros), "macros")
# --- SPICE
d, real = own("spice")
s = open(os.path.join(real, "gf180mcu_ocd_io.spice")).read()
for p in NEW:
    assert f".subckt gf180mcu_ocd_io__{p} " not in s, p
    s += "\n" + open(f"{up}/netlist/schematic/gf180mcu_ocd_io__{p}.spice").read()
open(os.path.join(d, "gf180mcu_ocd_io.spice"), "w").write(s)
print("spice:", len(re.findall(r"^\.subckt ", s, re.M | re.I)), "subcircuits")
