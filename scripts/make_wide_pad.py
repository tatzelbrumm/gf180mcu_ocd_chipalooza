#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
#
# make_wide_pad.py:  a wide custom pad for config.txt "absorb=<lo>,<hi>" (scripts/wide_pads.py).
#
# usage:  python3 scripts/make_wide_pad.py <pad.mag> <lo> <hi>
#
# Writes <cell>_w<lo>_<hi>.mag next to the 75 x 350 um pad <cell>.mag:  a new cell that INSTANCES the pad unchanged
# (as "pad_0" at the origin, so the pad keeps its own views:  Magic writes it from its GDS_FILE if it has one, and
# nothing of its geometry, markers or labels is altered) plus <lo> instances of gf180mcu_padframe_fill10_rails at
# x -10*lo..0 and <hi> at x 75..75+10*hi;  abutment box (-10*lo, 0, 75+10*hi, 350), so the bond pad stays in place.
# The rails-only stripes abut the pad and each other exactly as the frame's fill10 cells do (buses by abutment only);
# below them the room is free for the pad's circuits, which the designer adds to the wide cell.
# The pad's port labels are repeated (sticky) in the wide cell, so the padframe generator finds the pins.
# The rails cell is made in magic/ by scripts/gen_fill10_rails.tcl;  the wide cell refers to it by a relative path.
# If ../verilog/*.v beside the pad's directory has the pad's module, the renamed module is written there too.

import os
import re
import sys

if len(sys.argv) != 4:
    sys.exit('usage: make_wide_pad.py <pad.mag> <lo> <hi>')
magfile, lo, hi = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
magdir, cell = os.path.dirname(os.path.abspath(magfile)), os.path.splitext(os.path.basename(magfile))[0]
new = cell + '_w' + str(lo) + '_' + str(hi)
with open(magfile, 'r') as ifile:
    s = ifile.read()
if not re.search(r'^magscale 1 10$', s, re.M) or 'string FIXED_BBOX 0 0 15000 70000' not in s:
    sys.exit(cell + ': expected magscale 1 10 and the abutment box 0 0 75 350')
railsdir = os.path.relpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'magic'), magdir)

lines = ['magic', 'tech gf180mcuD', 'magscale 1 10', 'timestamp 0', '<< checkpaint >>',
         'rect ' + str(-2000 * lo - 2000) + ' -2000 ' + str(15000 + 2000 * hi + 2000) + ' 72000',
         'use ' + cell + '  pad_0', 'timestamp 0', 'transform 1 0 0 0 1 0', 'box 0 0 15000 70000']
xs = [-2000 * (k + 1) for k in range(lo)] + [15000 + 2000 * k for k in range(hi)]
for k, x in enumerate(xs):
    lines += ['use gf180mcu_padframe_fill10_rails  absorbed_' + str(k) + ' ' + railsdir, 'timestamp 0',
              'transform 1 0 ' + str(x) + ' 0 1 0', 'box 0 0 2000 70000']
# The pad's labels and ports, made sticky so that they keep their layer without paint in this cell.
lmatch = re.search(r'^<< labels >>\n(.*?)(?=^<< )', s, re.M | re.S)
if lmatch:
    lines.append('<< labels >>')
    for line in lmatch.group(1).splitlines():
        words = line.split()
        if words and words[0] in ('flabel', 'rlabel') and words[2] != 's':
            words.insert(2, 's')
            line = ' '.join(words)
        lines.append(line)
lines.append('<< properties >>')
lines.append('string FIXED_BBOX ' + str(-2000 * lo) + ' 0 ' + str(15000 + 2000 * hi) + ' 70000')
lines += re.findall(r'^string LEF.*$', s, re.M)
lines.append('<< end >>')
with open(os.path.join(magdir, new + '.mag'), 'w') as ofile:
    ofile.write('\n'.join(lines) + '\n')

vdir = os.path.join(os.path.dirname(magdir), 'verilog')
if os.path.isdir(vdir):
    vtext = ''.join(open(os.path.join(vdir, f)).read() for f in sorted(os.listdir(vdir)) if f.endswith('.v'))
    m = re.search(r'^module[ \t]+' + re.escape(cell) + r'\b.*?^endmodule', vtext, re.M | re.S)
    if m:
        with open(os.path.join(vdir, new + '.v'), 'w') as ofile:
            ofile.write('// ' + new + ': ' + cell + ' widened by ' + str(lo) + ' + ' + str(hi)
                        + ' fill10 (scripts/make_wide_pad.py)\n'
                        + re.sub(r'^module[ \t]+' + re.escape(cell), 'module ' + new, m.group(0)) + '\n')
print(new, 'abutment box', -10 * lo, 0, 75 + 10 * hi, 350)
