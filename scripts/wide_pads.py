#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
#
# wide_pads.py:  wide custom pads that absorb pad-frame filler cells.
#
# Used by parse_config.py.  A dedicated pad line of config.txt may end in an
# optional field "absorb=<n>":
#
#	s16_an[1]:	my_wide_pad		s16_an_1	absorb=3
#
# The pad then takes the room of <n> gf180mcu_ocd_io__fill10 cells (10 um each)
# on EACH side, so it is 75 + 20*n um wide.  The spacer runs on both sides of
# the pad lose <n> fill10 each;  the fill5 (or brk5) and fill1 cells of every
# run stay, so neighbouring pads never abut, and every other pad keeps its
# position.  The bond pad of the wide cell must stay centred (at x 10*n to
# 10*n+75 of its abutment box), so it stays exactly where the 75 um pad was.
# The wide cell must carry the pad ring's Metal3-Metal5 rails over its whole
# width (magic/gf180mcu_padframe_fill10_rails.mag is a rails-only fill10).
#
# Without any "absorb=" field (or with absorb=0) nothing here changes a byte of
# the generated files.

import os
import re

absorbrex = re.compile(r'^absorb=([0-9]+)$')
placerex = re.compile(r'^place_pad_(bottom|right|top|left)[ \t]+pad_s([0-9]+)_an_([0-9]+)[ \t]')
spacerex = re.compile(r'^place_spacers_(bottom|right|top|left)[ \t]+([0-9]+)(?:[ \t]+([0-9s]+))?[ \t]*$')

# fill10 cells per spacer run (scripts/gen_padframe_template.tcl, place_spacers_*)
FILL10_PER_RUN = {'bottom': 12, 'top': 12, 'right': 9, 'left': 9}


def parse_absorb(field):
    """Return the absorbed fill10 count per side of an optional 'absorb=<n>' field."""
    if field is None or field == '':
        return 0
    amatch = re.match(absorbrex, field)
    if not amatch:
        raise ValueError('bad field "' + field + '" (expected absorb=<n>)')
    return int(amatch.group(1))


def pad_width(cellname, project_path):
    """Width in um of a custom pad cell's abutment box, or None if no view is found.
    Looks at FIXED_BBOX of magic/custom_io/<cell>.mag (scripts/setup_custom.sh) and of
    custom_pads/*/mag/<cell>.mag, then at SIZE in a LEF view next to them."""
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
                return (int(bmatch.group(3)) - int(bmatch.group(1))) * 0.05 * a / b
        leffile = os.path.join(os.path.dirname(d), 'lef', cellname + '.lef')
        if os.path.isfile(leffile):
            with open(leffile, 'r') as ifile:
                lmatch = re.search(r'^\s*SIZE\s+([0-9.]+)\s+BY', ifile.read(), re.M)
            if lmatch:
                return float(lmatch.group(1))
    return None


def check_widths(padlist, project_path):
    """padlist[slot, pin] = [pad_type, signal_name, absorb].  Returns the number of errors."""
    errors = 0
    for (slot, pin), rec in sorted(padlist.items()):
        n = rec[2]
        if n == 0:
            continue
        want = 75 + 20 * n
        width = pad_width(rec[0], project_path)
        name = 's' + slot + '_an[' + pin + ']'
        if width is None:
            print('Warning:  ' + name + ' absorb=' + str(n) + ':  no view of ' + rec[0]
                  + ' found, width not checked (must be ' + str(want) + ' um)')
        elif abs(width - want) > 0.001:
            print('Error:  ' + name + ' absorb=' + str(n) + ' needs a ' + str(want) + ' um wide pad, but '
                  + rec[0] + ' is ' + str(width) + ' um wide')
            errors += 1
    return errors


def spacer_lines(side, idx, extra, trim):
    """The place_pad_<side> lines that place_spacers_<side> would run, with 'trim' fewer fill10."""
    nfill = FILL10_PER_RUN[side]
    lines = []
    def put(i, cell):
        lines.append('place_pad_' + side + ' spacer_' + idx + chr(i + 97) + '\tgf180mcu_ocd_io__' + cell)
    n10 = nfill - trim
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


def absorb_fillers(tcl_lines, padlist):
    """Shorten the spacer runs beside wide pads in the lines of gen_padframe.tcl.
    Returns (new lines, number of errors).  Unchanged if no pad absorbs anything."""
    trims = {}
    for k, line in enumerate(tcl_lines):
        pmatch = re.match(placerex, line)
        if not pmatch:
            continue
        n = padlist[pmatch.group(2), pmatch.group(3)][2]
        if n == 0:
            continue
        for rng in (range(k - 1, -1, -1), range(k + 1, len(tcl_lines))):
            j = next(j for j in rng if re.match(spacerex, tcl_lines[j]))
            trims[j] = trims.get(j, 0) + n
    errors = 0
    out = []
    for k, line in enumerate(tcl_lines):
        if k not in trims:
            out.append(line)
            continue
        smatch = re.match(spacerex, line)
        side, idx, extra = smatch.group(1), smatch.group(2), smatch.group(3)
        if trims[k] > FILL10_PER_RUN[side]:
            print('Error:  spacer run ' + idx + ' has ' + str(FILL10_PER_RUN[side]) + ' fill10, wide pads absorb '
                  + str(trims[k]))
            errors += 1
            out.append(line)
            continue
        out.append('# ' + line.strip() + '\t(' + str(trims[k]) + ' fill10 absorbed by wide pads, wide_pads.py)')
        out += spacer_lines(side, idx, extra, trims[k])
    return out, errors
