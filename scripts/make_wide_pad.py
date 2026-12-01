#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
#
# make_wide_pad.py:  a wide custom pad for config.txt "absorb=<lo>,<hi>" (scripts/wide_pads.py).
#
# usage:  python3 scripts/make_wide_pad.py <pad.mag> <lo> <hi>
#
# Reads a 75 x 350 um custom pad (.mag with FIXED_BBOX 0 0 75 350) and writes <cell>_w<lo>_<hi>.mag next to it:
# the pad unchanged (pad-local coordinates, pins and bond pad stay;  pad at x 0..75) plus <lo> instances of
# gf180mcu_padframe_fill10_rails at x -10*lo..0 and <hi> at x 75..75+10*hi, abutment box (-10*lo, 0, 75+10*hi, 350).
# The rails-only stripes abut the pad and each other exactly as the frame's fill10 cells do, so the ring's Metal3 to
# Metal5 buses run on by abutment;  below them (Metal1, Metal2, devices) the room is free for the pad's circuits.
# Also copies magic/gf180mcu_padframe_fill10_rails.mag next to the pad (Magic looks for a subcell next to its
# parent) and, if ../verilog/*.v beside the pad's directory has the pad's module, writes the renamed module to
# ../verilog/<cell>_w<lo>_<hi>.v.  GDS_* properties are dropped, so Magic writes the new cell from the .mag.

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
s = re.sub(r'^string GDS_(START|END|FILE) .*\n', '', s, flags=re.M)
xs = [-2000 * (k + 1) for k in range(lo)] + [15000 + 2000 * k for k in range(hi)]
uses = ''.join('use gf180mcu_padframe_fill10_rails  absorbed_' + str(k) + '\ntimestamp 0\ntransform 1 0 ' + str(x)
               + ' 0 1 0\nbox 0 0 2000 70000\n' for k, x in enumerate(xs))
key = '<< labels >>' if '<< labels >>' in s else '<< properties >>'
s = s.replace(key, uses + key, 1)
s = s.replace('string FIXED_BBOX 0 0 15000 70000',
              'string FIXED_BBOX ' + str(-2000 * lo) + ' 0 ' + str(15000 + 2000 * hi) + ' 70000')
s = re.sub(r'(<< checkpaint >>\nrect) (-?\d+) (-?\d+) (-?\d+) (-?\d+)',
           lambda m: m.group(1) + ' ' + str(int(m.group(2)) - 2000 * lo) + ' ' + m.group(3) + ' '
           + str(int(m.group(4)) + 2000 * hi) + ' ' + m.group(5), s)
with open(os.path.join(magdir, new + '.mag'), 'w') as ofile:
    ofile.write(s)
rails = 'gf180mcu_padframe_fill10_rails.mag'
if not os.path.isfile(os.path.join(magdir, rails)):
    src = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'magic', rails)
    with open(src, 'r') as ifile, open(os.path.join(magdir, rails), 'w') as ofile:
        ofile.write(ifile.read())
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
