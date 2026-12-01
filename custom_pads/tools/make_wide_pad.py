# SPDX-License-Identifier: Apache-2.0
# make_wide_pad.py --- widen a custom pad by absorbing pad-frame filler stripes (10 um each) on either side.
# usage: python3 -I make_wide_pad.py <custom pad lib dir> <cell> <lo> <hi>
#   lo: stripes on the pad-local low-x side (x -10*lo..0), hi: on the high-x side (x 75..75+10*hi).
#   Writes mag/<cell>_w<lo>_<hi>.mag: the pad's own .mag (pad-local coordinates unchanged, so pins and the bond pad stay
#   where they are) plus gf180_cm_io__fill10_rails instances (Metal3-5 and Via3/4 of gf180mcu_ocd_io__fill10, nothing
#   below), abutment box (-10*lo, 0, 75+10*hi, 350); and verilog/<cell>_w<lo>_<hi>.v (the module, renamed).
#   The free area under the rails (Metal1, Metal2, devices) is for the pad's own circuits.
#   config.txt then names the cell with "absorb=<lo>,<hi>" (scripts/parse_config.py checks the width).
import sys, os, re
lib, cell, lo, hi = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
new = f'{cell}_w{lo}_{hi}'
s = open(os.path.join(lib, 'mag', cell + '.mag')).read()
if 'string FIXED_BBOX 0 0 15000 70000' not in s:
    sys.exit(f'{cell}: abutment box is not 0 0 75 350')
s = re.sub(r'^string GDS_(START|END|FILE) .*\n', '', s, flags=re.M)   # Magic must write the cell from the .mag
uses = ''
xs = [-2000 * (k + 1) for k in range(lo)] + [15000 + 2000 * k for k in range(hi)]
for k, x in enumerate(xs):
    uses += (f'use gf180_cm_io__fill10_rails  absorbed_{k}\ntimestamp 0\n'
             f'transform 1 0 {x} 0 1 0\nbox 0 0 2000 70000\n')
s = s.replace('<< labels >>', uses + '<< labels >>', 1) if '<< labels >>' in s else s.replace('<< properties >>', uses + '<< properties >>', 1)
s = s.replace('string FIXED_BBOX 0 0 15000 70000', f'string FIXED_BBOX {-2000 * lo} 0 {15000 + 2000 * hi} 70000')
s = re.sub(r'(<< checkpaint >>\nrect) (-?\d+) (-?\d+) (-?\d+) (-?\d+)',
           lambda m: f'{m.group(1)} {int(m.group(2)) - 2000 * lo} {m.group(3)} {int(m.group(4)) + 2000 * hi} {m.group(5)}', s)
open(os.path.join(lib, 'mag', new + '.mag'), 'w').write(s)
vtext = ''
for f in sorted(os.listdir(os.path.join(lib, 'verilog'))):
    if f.endswith('.v'): vtext += open(os.path.join(lib, 'verilog', f)).read()
m = re.search(r'^module[ \t]+' + re.escape(cell) + r'\b.*?^endmodule', vtext, re.M | re.S)
if not m: sys.exit(f'no verilog module {cell}')
open(os.path.join(lib, 'verilog', new + '.v'), 'w').write(
    f'// {new}: {cell} widened by {lo} + {hi} absorbed filler stripes (custom_pads/tools/make_wide_pad.py)\n'
    + re.sub(r'^module[ \t]+' + re.escape(cell), 'module ' + new, m.group(0)) + '\n')
print(new, 'abutment', -10 * lo, 0, 75 + 10 * hi, 350)
