#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
#
# wide_pads.py:  wide custom pads that take the room of pad-frame filler cells.
#
# Used by parse_config.py.  A dedicated pad line of config.txt may end in an
# optional field "absorb=<lo>,<hi>" ("absorb=<n>" is short for "absorb=<n>,<n>"):
#
#	s16_an[1]:	my_wide_pad		s16_an_1	absorb=4,4
#
# The pad takes the room of <lo> gf180mcu_ocd_io__fill10 cells (10 um each)
# on its pad-local low-x side and <hi> on its high-x side ("pad-local" as in
# the pad cell:  x 0..75 is the 75 um pad, y = 350 is the core edge), so it is
# 75 + 10*(lo+hi) um wide, with its abutment box at (-10*lo, 0, 75+10*hi, 350):
# the bond pad stays exactly where the 75 um pad had it, and no other pad
# moves.  Whole fill10 cells only;  the fill5 and fill1 cells of every spacer
# run stay, so pads never abut.  The wide cell must carry the pad ring's
# Metal3-Metal5 rails over its whole width (magic/gf180mcu_padframe_fill10_rails,
# fill10 with only those rails, made from the PDK's fill10 by
# scripts/gen_fill10_rails.tcl, which gen_padframe.tcl sources when a wide pad
# is declared;  scripts/make_wide_pad.py builds the wide cell).
#
# Refused (make config stops):  a spacer run from which the pads on its two
# sides take more fill10 together than it has (overlap), a run holding a ring
# break (brk5, the "s" runs of place_spacers_*:  supply domains are separated
# there on purpose), a pad cell whose width or abutment box does not match.
#
# Without any "absorb=" field (or with absorb=0,0) nothing here changes a byte
# of the generated files.

import os
import re

absorbrex = re.compile(r'^absorb=([0-9]+)(?:,([0-9]+))?$')    # absorb=<n> is short for absorb=<n>,<n>
placerex = re.compile(r'^place_pad_(bottom|right|top|left)[ \t]+(pad_[^ \t]+)[ \t]+([^ \t]+)')
spacerex = re.compile(r'^place_spacers_(bottom|right|top|left)[ \t]+([0-9]+)(?:[ \t]+([0-9s]+))?[ \t]*$')
slotrex = re.compile(r'^pad_s([0-9]+)_an_([0-9]+)$')

# fill10 cells per spacer run (scripts/gen_padframe_template.tcl, place_spacers_*)
FILL10_PER_RUN = {'bottom': 12, 'top': 12, 'right': 9, 'left': 9}


def parse_absorb(field):
    """(lo, hi) of an optional 'absorb=<lo>,<hi>' field."""
    if field is None or field == '':
        return (0, 0)
    amatch = re.match(absorbrex, field)
    if not amatch:
        raise ValueError('bad field "' + field + '" (expected absorb=<lo>,<hi> or absorb=<n>)')
    lo = int(amatch.group(1))
    return (lo, int(amatch.group(2)) if amatch.group(2) is not None else lo)


def pad_box(cellname, project_path):
    """Abutment box (x0, y0, x1, y1) in um of a custom pad cell, or (None, width) from LEF, or None.
    Looks at FIXED_BBOX of magic/custom_io/<cell>.mag (scripts/setup_custom.sh) and of
    custom_pads/*/mag/<cell>.mag, then at SIZE of a LEF view next to them."""
    dirs = [os.path.join(project_path, 'magic', 'custom_io')]
    cpath = os.path.join(project_path, 'custom_pads')
    if os.path.isdir(cpath):
        dirs += [os.path.join(cpath, d, 'mag') for d in sorted(os.listdir(cpath))]
    for d in dirs:
        magfile = os.path.join(d, cellname + '.mag')
        if os.path.isfile(magfile):
            with open(magfile, 'r') as ifile:
                text = ifile.read()
            bmatch = re.search(r'^string FIXED_BBOX (-?[0-9]+) (-?[0-9]+) (-?[0-9]+) (-?[0-9]+)', text, re.M)
            smatch = re.search(r'^magscale ([0-9]+) ([0-9]+)', text, re.M)
            if bmatch:
                # gf180mcuD: 1 lambda = 0.05 um, internal unit = lambda * a / b
                a, b = (int(smatch.group(1)), int(smatch.group(2))) if smatch else (1, 1)
                return tuple(round(int(v) * 0.05 * a / b, 3) for v in bmatch.groups())
        leffile = os.path.join(os.path.dirname(d), 'lef', cellname + '.lef')
        if os.path.isfile(leffile):
            with open(leffile, 'r') as ifile:
                lmatch = re.search(r'^\s*SIZE\s+([0-9.]+)\s+BY', ifile.read(), re.M)
            if lmatch:
                return (None, float(lmatch.group(1)))
    return None


def check_cells(padlist, project_path):
    """padlist[slot, pin] = [pad_type, signal_name, (lo, hi)].  Returns the number of errors."""
    errors = 0
    for (slot, pin), rec in sorted(padlist.items()):
        lo, hi = rec[2]
        if (lo, hi) == (0, 0):
            continue
        name = 's' + slot + '_an[' + pin + '] absorb=' + str(lo) + ',' + str(hi)
        want = (-10.0 * lo, 0.0, 75.0 + 10.0 * hi, 350.0)
        box = pad_box(rec[0], project_path)
        if box is None:
            print('Warning:  ' + name + ':  no view of ' + rec[0] + ' found, its abutment box ' + str(want)
                  + ' is not checked')
        elif box[0] is None:
            if abs(box[1] - (want[2] - want[0])) > 0.001:
                print('Error:  ' + name + ' needs a ' + str(want[2] - want[0]) + ' um wide pad, but ' + rec[0]
                      + ' is ' + str(box[1]) + ' um wide (LEF)')
                errors += 1
        elif any(abs(u - v) > 0.001 for u, v in zip(box, want)):
            print('Error:  ' + name + ' needs the abutment box ' + str(want) + ' (bond pad in place), but '
                  + rec[0] + ' has ' + str(box))
            errors += 1
    return errors


def spacer_lines(side, idx, extra, trim):
    """The place_pad_<side> lines that place_spacers_<side> would run, with 'trim' fewer fill10."""
    lines = []
    def put(i, cell):
        lines.append('place_pad_' + side + ' spacer_' + idx + chr(i + 97) + '\tgf180mcu_ocd_io__' + cell)
    n10 = FILL10_PER_RUN[side] - trim
    for i in range(n10):
        put(i, 'fill10')
    i = n10
    if side in ('bottom', 'top'):
        put(i, 'fill5'); put(i + 1, 'fill1'); put(i + 2, 'fill1')
        for j in range(15, 15 + int(extra or 0)):
            put(j, 'fill1')
    else:
        if extra == 's':
            put(i, 'brk5')
            extra = 0
        else:
            put(i, 'fill5')
        for j in range(11, 11 + int(extra or 0)):
            put(j, 'fill1')
    return lines


def pad_label(inst):
    smatch = re.match(slotrex, inst)
    return 's' + smatch.group(1) + '_an[' + smatch.group(2) + ']' if smatch else inst


def absorb_fillers(tcl_lines, padlist):
    """Shorten the spacer runs beside wide pads in the lines of gen_padframe.tcl.
    Returns (new lines, number of errors).  Unchanged if no pad absorbs anything."""
    takers = {}         # spacer line index -> [(pad, stripes), ...]
    for k, line in enumerate(tcl_lines):
        pmatch = re.match(placerex, line)
        if not pmatch:
            continue
        smatch = re.match(slotrex, pmatch.group(2))
        if not smatch or (smatch.group(1), smatch.group(2)) not in padlist:
            continue
        side = pmatch.group(1)
        lo, hi = padlist[smatch.group(1), smatch.group(2)][2]
        # Pad-local low x faces the previous run on the bottom and right sides
        # (rotation 0 resp. 270) and the next run on the top and left sides
        # (rotation 180 resp. 90).
        before, after = (lo, hi) if side in ('bottom', 'right') else (hi, lo)
        for n, rng in ((before, range(k - 1, -1, -1)), (after, range(k + 1, len(tcl_lines)))):
            if n == 0:
                continue
            j = next(j for j in rng if re.match(spacerex, tcl_lines[j]))
            takers.setdefault(j, []).append((pad_label(pmatch.group(2)), n))
    errors = 0
    out = []
    for k, line in enumerate(tcl_lines):
        if k not in takers:
            out.append(line)
            continue
        smatch = re.match(spacerex, line)
        side, idx, extra = smatch.group(1), smatch.group(2), smatch.group(3)
        total = sum(n for _, n in takers[k])
        who = ' and '.join(p + ' (' + str(n) + ')' for p, n in takers[k])
        if extra == 's':
            print('Error:  spacer run ' + idx + ' (' + side + ') holds the ring break brk5;  it separates supply '
                  + 'domains and must not be absorbed:  ' + who)
            errors += 1
            out.append(line)
            continue
        if total > FILL10_PER_RUN[side]:
            print('Error:  spacer run ' + idx + ' (' + side + ') has ' + str(FILL10_PER_RUN[side])
                  + ' fill10, but ' + who + ' take ' + str(total) + ' (the pads would overlap)')
            errors += 1
            out.append(line)
            continue
        out.append('# ' + line.strip() + '\t(' + str(total) + ' fill10 taken by ' + who + ';  wide_pads.py)')
        out += spacer_lines(side, idx, extra, total)
    return out, errors


def add_rails_cell(tcl_lines, padlist):
    """If a wide pad is declared, have gen_padframe.tcl make magic/gf180mcu_padframe_fill10_rails.mag from the PDK's
    fill10 (scripts/gen_fill10_rails.tcl) before it creates the pad frame.  Unchanged otherwise."""
    if all(rec[2] == (0, 0) for rec in padlist.values()):
        return tcl_lines
    k = next(k for k, line in enumerate(tcl_lines) if line.startswith('load gf180mcu_padframe'))
    return tcl_lines[:k] + ['# Rails-only fill10 for the wide custom pads (wide_pads.py)', 'set ::wide_pads_inline 1',
                            'source ../scripts/gen_fill10_rails.tcl', ''] + tcl_lines[k:]
