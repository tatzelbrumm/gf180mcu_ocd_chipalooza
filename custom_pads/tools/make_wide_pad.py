# SPDX-License-Identifier: Apache-2.0
# make_wide_pad.py --- a wide custom pad for config.txt "absorb=<n>" (scripts/wide_pads.py).
# usage: python3 -I make_wide_pad.py <custom pad lib dir> <cell> <n>
#   Writes <lib>/mag/<cell>_w<n>.mag: the 75 x 350 um pad's own .mag unchanged (pad-local coordinates, pins and bond pad
#   stay; pad at x 0..75) plus <n> instances of magic/gf180mcu_padframe_fill10_rails on each side (x -10n..0 and
#   75..75+10n): the pad ring's Metal3-5 rails, nothing below, so Metal1/Metal2 and devices there are free for the pad's
#   circuits.  Abutment box (-10n, 0, 75+10n, 350): the bond pad is centred.  Also <lib>/verilog/<cell>_w<n>.v, and a copy
#   of the rails cell in <lib>/mag/ (Magic resolves the subcell next to the pad).
import sys, os, re
lib, cell, n = sys.argv[1], sys.argv[2], int(sys.argv[3])
new = f'{cell}_w{n}'
s = open(os.path.join(lib, 'mag', cell + '.mag')).read()
if 'string FIXED_BBOX 0 0 15000 70000' not in s:
    sys.exit(f'{cell}: abutment box is not 0 0 75 350')
s = re.sub(r'^string GDS_(START|END|FILE) .*\n', '', s, flags=re.M)   # Magic must write the cell from the .mag
xs = [-2000 * (k + 1) for k in range(n)] + [15000 + 2000 * k for k in range(n)]
uses = ''.join(f'use gf180mcu_padframe_fill10_rails  absorbed_{k}\ntimestamp 0\ntransform 1 0 {x} 0 1 0\n'
               f'box 0 0 2000 70000\n' for k, x in enumerate(xs))
key = '<< labels >>' if '<< labels >>' in s else '<< properties >>'
s = s.replace(key, uses + key, 1)
s = s.replace('string FIXED_BBOX 0 0 15000 70000', f'string FIXED_BBOX {-2000 * n} 0 {15000 + 2000 * n} 70000')
s = re.sub(r'(<< checkpaint >>\nrect) (-?\d+) (-?\d+) (-?\d+) (-?\d+)',
           lambda m: f'{m.group(1)} {int(m.group(2)) - 2000 * n} {m.group(3)} {int(m.group(4)) + 2000 * n} {m.group(5)}', s)
open(os.path.join(lib, 'mag', new + '.mag'), 'w').write(s)
# Magic looks for the subcell next to the pad (the instance carries the pad's path), so keep a copy there.
rails = 'gf180mcu_padframe_fill10_rails.mag'
here = os.path.join(lib, 'mag', rails)
if not os.path.isfile(here):
    top = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'magic', rails)
    open(here, 'w').write(open(top).read())
vtext = ''.join(open(os.path.join(lib, 'verilog', f)).read() for f in sorted(os.listdir(os.path.join(lib, 'verilog'))) if f.endswith('.v'))
m = re.search(r'^module[ \t]+' + re.escape(cell) + r'\b.*?^endmodule', vtext, re.M | re.S)
if not m: sys.exit(f'no verilog module {cell}')
open(os.path.join(lib, 'verilog', new + '.v'), 'w').write(
    f'// {new}: {cell} widened by {n} absorbed fill10 on each side (custom_pads/tools/make_wide_pad.py)\n'
    + re.sub(r'^module[ \t]+' + re.escape(cell), 'module ' + new, m.group(0)) + '\n')
print(new, 'abutment', -10 * n, 0, 75 + 10 * n, 350)
