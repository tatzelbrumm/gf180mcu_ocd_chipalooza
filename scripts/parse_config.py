#!/bin/env python3
#---------------------------------------------------------------
# parse_config.py ---
#
# Parse the "config.txt" file with information about what type
# of pad is at each GPIO pin position (for slots 1 to 18, with a
# varying number of pins per slot), and what core signal name to
# use at that position.  Using that information, make replacements
# into the following files to produce the given output files:
#
#	verilog/gl/:
#
#	chipalooza_frame_wrapper_template.v --> chipalooza_frame_wrapper.v
#	gf180mcu_padframe_template.v --> gf180mcu_padframe.v
#
#	scripts/:
#
#	gen_padframe_template.tcl --> gen_padframe.tcl
#
# If any of the output files (chipalooza_frame_wrapper.v,
# gf180mcu_padframe.v, or gen_padframe.tcl) exists, the flag an error
# and halt immediately.
#
# This script is specific to foundry process GF GF180MCU.
#
#---------------------------------------------------------------

import os
import sys
import re

#-----------------------------------------------------------------
# Wide custom pads (optional "absorb=<lo>,<hi>" at the end of an
# s<N>_an[k] line;  "absorb=<n>" is short for <n>,<n>).
#
# Two forms of pad cell, told apart by their width:
#  - 75 x 350 um, its circuits extending into the absorbed room:  the frame
#    places rails-only fill10 there (below);
#  - 75 + 10*(lo+hi) um wide, bringing its own rails over the absorbed room:
#    the frame only leaves the fill10 out.
# In the first form, the custom pad (a standard 75 x 350 um cell in magic/custom_io/, made by
# scripts/setup_custom.sh, or in custom_pads/<lib>/mag/) may extend its own circuits <lo> fill10 widths
# (10 um each) beyond its pad-local low-x edge and <hi> beyond its high-x
# edge, under the pad ring's rails, but nothing on Metal3-Metal5 there.  In
# gen_padframe.tcl the fill10 cells in that room are replaced by
# gf180mcu_padframe_fill10_rails (fill10 with only its Metal3-Metal5 rails,
# made from the PDK's fill10 when the frame is built), so the supply buses
# run on by abutment, the pad and its bond pad stay where they are, and no
# other pad moves.  The fill5 / fill1 of every spacer run stay.
#
# Refused (make config stops):  two pads taking more fill10 from one run
# than it has, any absorption from a run holding the ring break brk5 (it
# separates supply domains), a malformed field, a pad whose width is neither
# 75 um nor 75 + 10*(lo+hi) um.  Without any absorb= field nothing changes.
#-----------------------------------------------------------------

absorbrex = re.compile(r'^absorb=([0-9]+)(?:,([0-9]+))?$')
placerex = re.compile(r'^place_pad_(bottom|right|top|left)[ \t]+pad_s([0-9]+)_an_([0-9]+)[ \t]')
spacerex = re.compile(r'^place_spacers_(bottom|right|top|left)[ \t]+([0-9]+)(?:[ \t]+([0-9s]+))?[ \t]*$')

# fill10 cells per spacer run (gen_padframe_template.tcl, place_spacers_*)
fill10_per_run = {'bottom': 12, 'top': 12, 'right': 9, 'left': 9}

def parse_absorb(field):
    if field is None or field == '':
        return (0, 0)
    amatch = re.match(absorbrex, field)
    if not amatch:
        raise ValueError('bad field "' + field + '" (expected absorb=<lo>,<hi> or absorb=<n>)')
    lo = int(amatch.group(1))
    return (lo, int(amatch.group(2)) if amatch.group(2) is not None else lo)

def custom_pad_box(cellname):
    # Abutment box (um) of a custom pad from FIXED_BBOX of its .mag (in
    # magic/custom_io/ or custom_pads/*/mag/), or None
    cands = [os.path.join(project_path, 'magic', 'custom_io', cellname + '.mag')]
    cpath = os.path.join(project_path, 'custom_pads')
    if os.path.isdir(cpath):
        cands += [os.path.join(cpath, d, 'mag', cellname + '.mag') for d in sorted(os.listdir(cpath))]
    cands = [f for f in cands if os.path.isfile(f)]
    if not cands:
        return None
    magfile = cands[0]
    with open(magfile, 'r') as ifile:
        text = ifile.read()
    bmatch = re.search(r'^string FIXED_BBOX (-?[0-9]+) (-?[0-9]+) (-?[0-9]+) (-?[0-9]+)', text, re.M)
    smatch = re.search(r'^magscale ([0-9]+) ([0-9]+)', text, re.M)
    if not bmatch:
        return None
    a, b = (int(smatch.group(1)), int(smatch.group(2))) if smatch else (1, 1)
    return tuple(round(int(v) * 0.05 * a / b, 3) for v in bmatch.groups())

def spacer_lines(side, idx, extra, take_before, take_after, own_before=0, own_after=0):
    # The place_pad_<side> lines that place_spacers_<side> would run, with
    # the first take_before and the last take_after fill10 widths of the run
    # given to the wide pads beside it as rails-only stripes.
    lines = []
    def put(name, cell):
        lines.append('place_pad_' + side + ' spacer_' + idx + name + '\t' + cell)
    # own_before / own_after:  fill10 widths taken by a wide pad cell that
    # brings its own rails (nothing is placed there)
    for k in range(take_before):
        put('_wa' + str(k), 'gf180mcu_padframe_fill10_rails')
    for i in range(fill10_per_run[side] - take_before - take_after - own_before - own_after):
        put(chr(i + 97), 'gf180mcu_ocd_io__fill10')
    i = fill10_per_run[side] - take_before - take_after - own_before - own_after
    if side in ('bottom', 'top'):
        put(chr(i + 97), 'gf180mcu_ocd_io__fill5')
        put(chr(i + 98), 'gf180mcu_ocd_io__fill1')
        put(chr(i + 99), 'gf180mcu_ocd_io__fill1')
        for j in range(15, 15 + int(extra or 0)):
            put(chr(j + 97), 'gf180mcu_ocd_io__fill1')
    else:
        if extra == 's':
            put(chr(i + 97), 'gf180mcu_ocd_io__brk5')
            extra = 0
        else:
            put(chr(i + 97), 'gf180mcu_ocd_io__fill5')
        for j in range(11, 11 + int(extra or 0)):
            put(chr(j + 97), 'gf180mcu_ocd_io__fill1')
    for k in range(take_after):
        put('_wb' + str(k), 'gf180mcu_padframe_fill10_rails')
    return lines

# Tcl for gen_padframe.tcl:  make gf180mcu_padframe_fill10_rails.mag in magic/
# from the PDK's fill10, keeping only Metal3, Via3, Metal4, Via4, Metal5.
rails_tcl = r'''# Rails-only fill10 for wide custom pads (absorb= in config.txt)
load gf180mcu_ocd_io__fill10 -silent
select top cell
expand
flatten gf180mcu_padframe_fill10_rails
load gf180mcu_padframe_fill10_rails -silent
select top cell
box values -1 -1 11 351
erase *,-m3,-via3,-m4,-via4,-m5
foreach t {m1 m2 via1 via2} {catch {erase $t}}
erase labels
property FIXED_BBOX "0 0 10 350"
save gf180mcu_padframe_fill10_rails
set fh [open gf180mcu_padframe_fill10_rails.mag r]; set text [read $fh]; close $fh
set out {}; set keep 1
foreach line [split $text "\n"] {
    if {[regexp {^<< (.*) >>$} $line -> layer]} {
	set keep [expr {[lsearch -exact {checkpaint metal3 via3 metal4 via4 metal5 properties end} $layer] >= 0}]
    }
    if {$keep || [regexp {^(magic|tech|magscale|timestamp)} $line]} {lappend out $line}
}
set fh [open gf180mcu_padframe_fill10_rails.mag w]; puts -nonewline $fh [join $out "\n"]; close $fh
load gf180mcu_padframe_fill10_rails -silent
'''

def absorb_fillers(tcl_lines, padlist):
    # Returns (new lines of gen_padframe.tcl, number of errors);  unchanged
    # if no pad absorbs anything.
    takers = {}         # spacer line index -> {'before': [(pad, n)], 'after': [(pad, n)]}
    for k, line in enumerate(tcl_lines):
        pmatch = re.match(placerex, line)
        if not pmatch or (pmatch.group(2), pmatch.group(3)) not in padlist:
            continue
        side = pmatch.group(1)
        lo, hi = padlist[pmatch.group(2), pmatch.group(3)][2]
        # Pad-local low x faces the previous run on the bottom and right
        # sides (rotation 0 resp. 270) and the next run on the top and left
        # sides (rotation 180 resp. 90).
        prev_n, next_n = (lo, hi) if side in ('bottom', 'right') else (hi, lo)
        name = 's' + pmatch.group(2) + '_an[' + pmatch.group(3) + ']'
        own = padlist[pmatch.group(2), pmatch.group(3)][3]   # wide cell with its own rails
        for n, rng, where in ((prev_n, range(k - 1, -1, -1), 'after'), (next_n, range(k + 1, len(tcl_lines)), 'before')):
            if n == 0:
                continue
            j = next(j for j in rng if re.match(spacerex, tcl_lines[j]))
            takers.setdefault(j, {'before': [], 'after': []})[where].append((name, n, own))
    if not takers:
        return tcl_lines, 0
    need_rails = any(not t[2] for v in takers.values() for t in v['before'] + v['after'])
    errors = 0
    out = []
    for k, line in enumerate(tcl_lines):
        if line.startswith('load gf180mcu_padframe') and need_rails:
            out += rails_tcl.splitlines() + ['']
        if k not in takers:
            out.append(line)
            continue
        smatch = re.match(spacerex, line)
        side, idx, extra = smatch.group(1), smatch.group(2), smatch.group(3)
        tb = sum(n for _, n, o in takers[k]['before'] if not o)
        ta = sum(n for _, n, o in takers[k]['after'] if not o)
        ob = sum(n for _, n, o in takers[k]['before'] if o)
        oa = sum(n for _, n, o in takers[k]['after'] if o)
        who = ' and '.join(p + ' (' + str(n) + ')' for p, n, o in takers[k]['before'] + takers[k]['after'])
        if extra == 's':
            print('Error:  spacer run ' + idx + ' (' + side + ') holds the ring break brk5;  it separates supply '
                  + 'domains and must not be absorbed:  ' + who)
            errors += 1
            out.append(line)
        elif tb + ta + ob + oa > fill10_per_run[side]:
            print('Error:  spacer run ' + idx + ' (' + side + ') has ' + str(fill10_per_run[side])
                  + ' fill10, but ' + who + ' take ' + str(tb + ta + ob + oa) + ' (the pads would overlap)')
            errors += 1
            out.append(line)
        else:
            out.append('# ' + line.strip() + '\t(' + str(tb + ta + ob + oa) + ' fill10 widths taken by ' + who + ')')
            out += spacer_lines(side, idx, extra, tb, ta, ob, oa)
    return out, errors

wide_pad_errors = 0

# All files can be found relative to the location of this script.

script_file = os.path.realpath(__file__)
script_path = os.path.split(script_file)[0]
project_path = os.path.split(script_path)[0]
verilog_path = os.path.join(project_path, 'verilog')
verilog_gl_path = os.path.join(verilog_path, 'gl')

# Read the "config.txt" file from the project root directory

config_file = os.path.join(project_path, 'config.txt')
tcl_in_file = os.path.join(script_path, 'gen_padframe_template.tcl')
tcl_out_file = os.path.join(script_path, 'gen_padframe.tcl')
padframe_in_file = os.path.join(script_path, 'gf180mcu_padframe_template.v')
padframe_out_file = os.path.join(verilog_gl_path, 'gf180mcu_padframe.v')
wrapper_in_file = os.path.join(script_path, 'chipalooza_frame_wrapper_template.v')
wrapper_out_file = os.path.join(verilog_gl_path, 'chipalooza_frame_wrapper.v')

if not os.path.exists(config_file):
    print('Error:  Configuration file "config.txt" not found in project root directory.')
    print('        Expected project path is: ' + project_path)
    print('        Nothing to do, so quitting.')
    sys.exit(1)

if os.path.exists(tcl_out_file):
    print('Error:  Tcl script scripts/gen_padframe.tcl exists.')
    # print('        File is: ' + tcl_out_file)
    print('        Remove it or rename it before running this script.')
    sys.exit(1)

if os.path.exists(padframe_out_file):
    print('Error:  Padframe netlist verilog/gl/gf180mcu_padframe.v exists.')
    # print('        File is: ' + padframe_out_file)
    print('        Remove it or rename it before running this script.')
    sys.exit(1)

if os.path.exists(wrapper_out_file):
    print('Error:  Project wrapper netlist verilog/gl/chipalooza_frame_wrapper.v exists.')
    # print('        File is: ' + wrapper_out_file)
    print('        Remove it or rename it before running this script.')
    sys.exit(1)

# Pad types that are handled like the analog pad gf180mcu_ocd_io__asig_5p0:
# a single signal pin ASIG5V, which is both the bond pad and the core-facing
# terminal (the core signal is the pad net).  Custom analog pads of the same
# form factor are added here.  Any other name is a "Bad pad type".
analog_pad_types = {
    'gf180mcu_ocd_io__asig_5p0',
}

# Custom pads (custom_pads/<lib>/): pad cells of the same size as the
# gf180mcu_ocd_io pads with a bond pad pin "pad" (or "PAD") and any number of
# core-side pins.  Their pins and directions (as seen from the pad) are read
# from the verilog modules in custom_pads/*/verilog/*.v;  the supply pins
# DVDD DVSS VDD VSS are connected by the padframe template.  In the padframe
# the bond pad pin connects to s<N>_an[k] and each core-side pin <p> to the
# core signal <signal name>_<p>, labelled at the core edge of the pad.
custom_pads_path = os.path.join(project_path, 'custom_pads')
custom_pad_types = {}
supply_pins = {'DVDD', 'DVSS', 'VDD', 'VSS'}
modrex = re.compile(r'^module[ \t]+([^ \t(]+)[ \t]*\((.*?)\);(.*?)^endmodule', re.M | re.S)
dirrex = re.compile(r'^[ \t]*(input|output|inout)[ \t]+(?:wire[ \t]+)?([^;]+);', re.M)
if os.path.isdir(custom_pads_path):
    for lib in sorted(os.listdir(custom_pads_path)):
        vdir = os.path.join(custom_pads_path, lib, 'verilog')
        if not os.path.isdir(vdir):
            continue
        for vfile in sorted(os.listdir(vdir)):
            if not vfile.endswith('.v') or '__blackbox' in vfile:
                continue
            with open(os.path.join(vdir, vfile), 'r') as ifile:
                vtext = ifile.read()
            for mmatch in re.finditer(modrex, vtext):
                cellname = mmatch.group(1)
                ports = [x.strip() for x in mmatch.group(2).split(',')]
                dirs = {}
                for dmatch in re.finditer(dirrex, mmatch.group(3)):
                    for x in dmatch.group(2).split(','):
                        dirs[x.strip()] = dmatch.group(1)
                padpin = [x for x in ports if x in ('pad', 'PAD')]
                if len(padpin) != 1:
                    print('Error:  custom pad ' + cellname + ' has no single pin "pad" or "PAD"')
                    sys.exit(1)
                pins = [(x, dirs.get(x, 'inout')) for x in ports
                        if x not in supply_pins and x != padpin[0]]
                custom_pad_types[cellname] = {'pad': padpin[0], 'pins': pins}

# An optional last field "absorb=<lo>,<hi>" makes a wide custom pad (see above)
idxrex = re.compile(r'^s([0-9]+)_an\[([0-9]+)\]:[ \t]+([^ \t]+)[ \t]+([^ \t]+)(?:[ \t]+([^ \t]+))?[ \t]*$')

# Create a dictionary of pad types and signal names, indexed by tuple of slot
# and pin number
padlist = {}

# Count of unknown pad types.  parse_config.py used to print "Bad pad type"
# and carry on, writing broken output (and exiting 0).  It now stops.
bad_pad_types = 0

with open(config_file, 'r') as ifile:
    clines = ifile.read().splitlines()
    for line in clines:
        imatch = re.match(idxrex, line)
        if imatch:
            slot_index = imatch.group(1)
            pin_index = imatch.group(2)
            pad_type = imatch.group(3)
            signal_name = imatch.group(4)
            try:
                absorb = parse_absorb(imatch.group(5))
            except ValueError as err:
                print('Error:  s' + slot_index + '_an[' + pin_index + ']: ' + str(err))
                wide_pad_errors += 1
                absorb = (0, 0)
            padlist[slot_index, pin_index] = [pad_type, signal_name, absorb, False]

for (slot, pin), rec in sorted(padlist.items()):
    if rec[2] == (0, 0):
        continue
    lo, hi = rec[2]
    box = custom_pad_box(rec[0])
    name = 's' + slot + '_an[' + pin + '] absorb=' + str(lo) + ',' + str(hi)
    if box is None:
        print('Warning:  ' + name + ':  no .mag of ' + rec[0] + ' found, its width is not checked;  taken as a 75 um '
              + 'cell (rails-only fill10 in the absorbed room)')
    elif box[1] != 0.0 or box[3] != 350.0 or round(box[2] - box[0], 3) not in (75.0, 75.0 + 10 * (lo + hi)):
        print('Error:  ' + name + ':  ' + rec[0] + ' has the abutment box ' + str(box) + ';  its width must be 75 um '
              + '(circuits extend into the absorbed room) or ' + str(75 + 10 * (lo + hi)) + ' um (own rails)')
        wide_pad_errors += 1
    elif round(box[2] - box[0], 3) != 75.0:
        rec[3] = True

#-----------------------------------------------------------------
# Prepare the chipalooza_frame_wrapper.v netlist
#-----------------------------------------------------------------

sprex = re.compile(r'^([ \t]*)[^ \t]')

wrapper_lines = []
wrapper_message = 'This file is automatically generated.  Do not edit.'
with open(wrapper_in_file, 'r') as ifile:
    wlines = ifile.read().splitlines()
    for line in wlines:
        if 'TEMPLATE_MESSAGE' in line:
            newline = re.sub('TEMPLATE_MESSAGE', wrapper_message, line)
            wrapper_lines.append(newline)
        elif 'INPUT_OUTPUT_LIST' in line:
            smatch = re.match(sprex, line)
            spaces = smatch.group(1)
            for pad_idx in padlist.keys():
                entry = padlist[pad_idx]
                pad_type = entry[0]
                signal_name = entry[1]
                if pad_type.startswith('gf180mcu_ocd_io__in'):
                    # The input pad has the core facing signal and pullup/pulldown
                    newline = spaces + 'input  ' + signal_name + '_in,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'input  ' + signal_name + '_pullup,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'input  ' + signal_name + '_pulldown,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'input  ' + signal_name + '_one,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'input  ' + signal_name + '_zero,'
                elif pad_type.startswith('gf180mcu_ocd_io__bi_'):
                    # The bidirectional pads have a bunch of conotrols
                    newline = spaces + 'input ' + signal_name + '_in,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'output ' + signal_name + '_out,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'output ' + signal_name + '_oe,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'output ' + signal_name + '_ie,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'output ' + signal_name + '_pullup,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'output ' + signal_name + '_pullup,'
                    if pad_type.endswith('_a') or pad_type.endswith('_t'):
                        wrapper_lines.append(newline)
                        newline = spaces + 'output  ' + signal_name + '_drive_0,'
                        wrapper_lines.append(newline)
                        newline = spaces + 'output  ' + signal_name + '_drive_1,'
                    if pad_type.endswith('_a'):
                        wrapper_lines.append(newline)
                        newline = spaces + 'output  ' + signal_name + '_ana,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'input  ' + signal_name + '_one,'
                    wrapper_lines.append(newline)
                    newline = spaces + 'input  ' + signal_name + '_zero,'
                elif pad_type in analog_pad_types:
                    # The analog pad's core pin is the same net as the pad 
                    newline = spaces + '// (analog core pin = pad pin)'
                elif pad_type in custom_pad_types:
                    # Directions seen from the project:  a pad output is a project input
                    for pin, pdir in custom_pad_types[pad_type]['pins']:
                        wdir = {'output': 'input', 'input': 'output'}.get(pdir, 'inout')
                        wrapper_lines.append(spaces + wdir + ' ' + signal_name + '_' + pin + ',')
                    newline = spaces + '// (custom pad ' + pad_type + ')'
                else:
                    print('Error:  Bad pad type ' + pad_type)
                    newline = line
                    bad_pad_types += 1
                wrapper_lines.append(newline)
        else:
            wrapper_lines.append(line)

with open(wrapper_out_file, 'w') as ofile:
    for line in wrapper_lines:
        print(line, file=ofile)

print('Done with generating project wrapper verilog netlist')

#--------------------------------------------------
# Prepare the gf180mcu_padframe.v netlist
#--------------------------------------------------

padrex = re.compile(r'[ \t]*PAD_([0-9]+)_([0-9]+)_([A-Z]+)[ \t]*')

padframe_lines = []
padframe_message = '/* This file is automatically generated.  Do not edit. */'
with open(padframe_in_file, 'r') as ifile:
    plines = ifile.read().splitlines()
    for line in plines:
        if 'TEMPLATE_MESSAGE' in line:
            newline = re.sub('TEMPLATE_MESSAGE', padframe_message, line)
            padframe_lines.append(newline)
        elif 'PAD_' in line:
            pmatch = re.search(padrex, line)
            if not pmatch:
                print('Error: could not parse line "' + line + '"')
                continue
            pad_slot_idx = pmatch.group(1)
            pad_pin_idx = pmatch.group(2)
            pad_subs = pmatch.group(3)
            padrec = padlist[pad_slot_idx, pad_pin_idx]
            subtext = 'PAD_' + pad_slot_idx + '_' + pad_pin_idx + '_' + pad_subs
            pad_type = padrec[0]
            if pad_subs == 'TYPE':
                # Pad type is a simple string substitution
                newline = re.sub(subtext, pad_type, line)
            elif pad_subs == 'PAD':
                # Pad pin name is "PAD" except for analog pads which are "ASIG5V"
                # and use the pad name, not the signal name.
                # The analog pad has no other signals, so there is no ending comma.
                # (spaces and signal_name are taken from this line and this pad;
                # they used to be left over from the previous pad.)
                smatch = re.match(sprex, line)
                spaces = smatch.group(1)
                signal_name = padrec[1]
                # Reconstruct the pad name from slot index and pin index
                pad_name = 's' + pad_slot_idx + '_an[' + pad_pin_idx + ']'
                if pad_type in analog_pad_types:
                    newline = spaces + '.ASIG5V(' + pad_name + ')'
                elif pad_type in custom_pad_types:
                    newline = spaces + '.' + custom_pad_types[pad_type]['pad'] + '(' + pad_name + '),'
                else:
                    newline = spaces + '.PAD(' + signal_name + '),'
            elif pad_subs == 'SIGNALS':
                signal_name = padrec[1]
                smatch = re.match(sprex, line)
                spaces = smatch.group(1)
                # The pad signals depend on the pad type
                if pad_type.startswith('gf180mcu_ocd_io__in'):
                    newline = spaces + '.Y(' + signal_name + '_in),'
                    padframe_lines.append(newline)
                    newline = spaces + '.PU(' + signal_name + '_pullup),'
                    padframe_lines.append(newline)
                    newline = spaces + '.PD(' + signal_name + '_pulldown)'
                elif pad_type in analog_pad_types:
                    # For the analog pad, the core signal is the pad name
                    newline = spaces + '// (core signal name = pad name)'
                elif pad_type in custom_pad_types:
                    pins = custom_pad_types[pad_type]['pins']
                    for k, (pin, pdir) in enumerate(pins):
                        newline = spaces + '.' + pin + '(' + signal_name + '_' + pin + ')' + (',' if k < len(pins) - 1 else '')
                        if k < len(pins) - 1:
                            padframe_lines.append(newline)
                elif pad_type.startswith('gf180mcu_ocd_io__bi_'):
                    newline = spaces + '.IE(' + signal_name + '_ie),'
                    padframe_lines.append(newline)
                    newline = spaces + '.OE(' + signal_name + '_oe),'
                    padframe_lines.append(newline)
                    newline = spaces + '.A(' + signal_name + '_out),'
                    padframe_lines.append(newline)
                    newline = spaces + '.Y(' + signal_name + '_in),'
                    padframe_lines.append(newline)
                    newline = spaces + '.CS(' + signal_name + '_schmitt),'
                    padframe_lines.append(newline)
                    newline = spaces + '.SL(' + signal_name + '_slew),'
                    if pad_type.endswith('_a') or pad_type.endswith('_t'):
                        padframe_lines.append(newline)
                        newline = spaces + '.PDRV0(' + signal_name + '_drive_0),'
                        padframe_lines.append(newline)
                        newline = spaces + '.PDRV1(' + signal_name + '_drive_1),'
                    if pad_type.endswith('_a'):
                        padframe_lines.append(newline)
                        newline = spaces + '.ANA(' + signal_name + '_ana),'
                    padframe_lines.append(newline)
                    newline = spaces + '.PU(' + signal_name + '_pullup),'
                    padframe_lines.append(newline)
                    newline = spaces + '.PD(' + signal_name + '_pulldown)'
                else:
                    print('Bad pad type ' + pad_type)
                    newline = line
                    bad_pad_types += 1
            else:
                newline = line
            padframe_lines.append(newline)

        elif 'INPUT_OUTPUT' in line:
            smatch = re.match(sprex, line)
            spaces = smatch.group(1)
            for pad_idx in padlist.keys():
                padrec = padlist[pad_idx]
                pad_type = padrec[0]
                signal_name = padrec[1]

                if pad_type.startswith('gf180mcu_ocd_io__in'):
                    newline = spaces + 'output wire ' + signal_name + '_in,'
                    padframe_lines.append(newline)
                    newline = spaces + 'input wire ' + signal_name + '_pullup,'
                    padframe_lines.append(newline)
                    newline = spaces + 'input wire ' + signal_name + '_pulldown,'
                    padframe_lines.append(newline)
                    newline = spaces + 'output wire ' + signal_name + '_one,'
                    padframe_lines.append(newline)
                    newline = spaces + 'output wire ' + signal_name + '_zero,'
                elif pad_type in analog_pad_types:
                    newline = spaces + '// (analog core pin = pad pin)'
                elif pad_type in custom_pad_types:
                    for pin, pdir in custom_pad_types[pad_type]['pins']:
                        padframe_lines.append(spaces + pdir + ' wire ' + signal_name + '_' + pin + ',')
                    newline = spaces + '// (custom pad ' + pad_type + ')'
                elif pad_type.startswith('gf180mcu_ocd_io__bi_'):
                    newline = spaces + 'output wire ' + signal_name + '_in,'
                    padframe_lines.append(newline)
                    newline = spaces + 'input wire ' + signal_name + '_out,'
                    padframe_lines.append(newline)
                    newline = spaces + 'input wire ' + signal_name + '_oe,'
                    padframe_lines.append(newline)
                    newline = spaces + 'input wire ' + signal_name + '_ie,'
                    padframe_lines.append(newline)
                    newline = spaces + 'input wire ' + signal_name + '_pullup,'
                    padframe_lines.append(newline)
                    newline = spaces + 'input wire ' + signal_name + '_pulldown,'
                    padframe_lines.append(newline)
                    newline = spaces + 'input wire ' + signal_name + '_schmitt,'
                    padframe_lines.append(newline)
                    newline = spaces + 'input wire ' + signal_name + '_slew,'
                    if pad_type.endswith('_a') or pad_type.endswith('_t'):
                        padframe_lines.append(newline)
                        newline = spaces + 'input wire ' + signal_name + '_drive_0,'
                        padframe_lines.append(newline)
                        newline = spaces + 'input wire ' + signal_name + '_drive_1,'
                    if pad_type.endswith('_a'):
                        padframe_lines.append(newline)
                        newline = spaces + 'output wire ' + signal_name + '_ana,'
                    padframe_lines.append(newline)
                    newline = spaces + 'output wire ' + signal_name + '_one,'
                    padframe_lines.append(newline)
                    newline = spaces + 'output wire ' + signal_name + '_zero,'
                else:
                    print('Bad pad type ' + pad_type)
                    newline = line
                    bad_pad_types += 1
                padframe_lines.append(newline)

        elif 'CONSTANT_BLOCKS' in line:
            smatch = re.match(sprex, line)
            spaces = smatch.group(1)
            for pad_idx in padlist.keys():
                padrec = padlist[pad_idx]
                pad_type = padrec[0]
                signal_name = padrec[1]
                if '__bi_' in pad_type or '__in_' in pad_type:
                    newline = spaces + 'constant_block constant_block_' + signal_name + ' ('
                    padframe_lines.append(newline)
                    newline = spaces + r'    `ifdef USE_POWER_PINS'
                    padframe_lines.append(newline)
                    newline = spaces + r'	.vdd(vccd),'
                    padframe_lines.append(newline)
                    newline = spaces + r'	.vss(vssd),'
                    padframe_lines.append(newline)
                    newline = spaces + r'    `endif  /* USE_POWER_PINS */'
                    padframe_lines.append(newline)
                    newline = spaces + r'    .one(' + signal_name + '_one),'
                    padframe_lines.append(newline)
                    newline = spaces + r'    .zero(' + signal_name + '_zero)'
                    padframe_lines.append(newline)
                    newline = spaces + r');'
                    padframe_lines.append(newline)

        else:
            padframe_lines.append(line)

# The core signal list is the last part of the module's port list:  remove
# the comma after the last port before the closing ");".
for k, pline in enumerate(padframe_lines):
    if pline.strip() == ');':
        j = k - 1
        while j >= 0 and (padframe_lines[j].strip() == '' or padframe_lines[j].strip().startswith('//')):
            j -= 1
        if j >= 0 and padframe_lines[j].rstrip().endswith(','):
            padframe_lines[j] = padframe_lines[j].rstrip()[:-1]
        break

with open(padframe_out_file, 'w') as ofile:
    for line in padframe_lines:
        print(line, file=ofile)

print('Done with generating padframe verilog netlist')

#--------------------------------------------------
# Prepare the gen_padframe.tcl file
#--------------------------------------------------

tcl_lines = []
tcl_message = 'This file is automatically generated.  Do not edit'
with open(tcl_in_file, 'r') as ifile:
    tlines = ifile.read().splitlines()
    for line in tlines:
        if 'TEMPLATE_MESSAGE' in line:
            newline = re.sub('TEMPLATE_MESSAGE', tcl_message, line)
            tcl_lines.append(newline)
        elif 'PAD_' in line:
            pmatch = re.search(padrex, line)
            if not pmatch:
                print('Error: could not parse line "' + line + '"')
                continue
            pad_slot_idx = pmatch.group(1)
            pad_pin_idx = pmatch.group(2)
            pad_subs = pmatch.group(3)
            try:
                padrec = padlist[pad_slot_idx, pad_pin_idx]
            except:
                print('Error:  slot ' + str(pad_slot_idx) + ' pin ' + str(pad_pin_idx) + ' not found in ' + tcl_in_file)
                sys.exit(1)
            subtext = 'PAD_' + pad_slot_idx + '_' + pad_pin_idx + '_' + pad_subs
            pad_type = padrec[0]
            if pad_subs == 'TYPE':
                # Pad type is a simple string substitution
                newline = re.sub(subtext, pad_type, line)
            elif pad_subs == 'SIGNALS':
                signal_name = padrec[1]
                smatch = re.match(sprex, line)
                spaces = smatch.group(1)
                # The slot index dictates what side of the chip the pad is on
                slot_num = int(pad_slot_idx)
                if slot_num >= 0 and slot_num <= 9:
                    side = 'right'
                else:
                    side = 'left'

                # The pad signals depend on the pad type
                if pad_type.startswith('gf180mcu_ocd_io__in'):
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  Y    ' + signal_name + '_in'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  PU    ' + signal_name + '_pullup'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  PD    ' + signal_name + '_pulldown'
                elif pad_type in analog_pad_types:
                    # Note that in the padframe, since the analog core signal is
                    # connected directly to the pad, it has the name of the pad,
                    # not the given signal name.  The given signal name is used
                    # in the project wrapper.
                    newline = spaces + 'label_' + side + '_analog pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  pad s' + pad_slot_idx + r'_an\[' + pad_pin_idx + r'\]'

                elif pad_type in custom_pad_types:
                    # Each core-side pin is labelled like a digital pad signal
                    pins = custom_pad_types[pad_type]['pins']
                    for k, (pin, pdir) in enumerate(pins):
                        newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  ' + pin + '  ' + signal_name + '_' + pin
                        if k < len(pins) - 1:
                            tcl_lines.append(newline)

                elif pad_type.startswith('gf180mcu_ocd_io__bi_'):
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  A    ' + signal_name + '_out'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  Y    ' + signal_name + '_in'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  OE ' + signal_name + '_oe'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  IE ' + signal_name + '_ie'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  PU ' + signal_name + '_pullup'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  PD ' + signal_name + '_pulldown'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  SL ' + signal_name + '_slew'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  CS ' + signal_name + '_schmitt'
                    if pad_type.endswith('_a') or pad_type.endswith('_t'):
                        tcl_lines.append(newline)
                        newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  PDRV0 ' + signal_name + '_drive_0'
                        tcl_lines.append(newline)
                        newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  PDRV1 ' + signal_name + '_drive_1'
                    if pad_type.endswith('_a'):
                        tcl_lines.append(newline)
                        newline = spaces + 'label_' + side + '_signal pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + '  ANA ' + signal_name + '_ana'
                else:
                    print('Error:  Bad pad type ' + pad_type)
                    bad_pad_types += 1
                    newline = line

            tcl_lines.append(newline)

        elif 'CONSTANT_BLOCKS' in line:
            smatch = re.match(sprex, line)
            spaces = smatch.group(1)
            for pad_idx in padlist.keys():
                padrec = padlist[pad_idx]
                pad_slot_idx = pad_idx[0]
                pad_pin_idx = pad_idx[1]
                pad_type = padrec[0]
                signal_name = padrec[1]
                if '__in_' in pad_type or '__bi_' in pad_type:
                    slot_num = int(pad_slot_idx)
                    if slot_num >= 0 and slot_num <= 9:
                        side = 'right'
                    else:
                        side = 'left'
                    newline = spaces + 'add_constant_' + side + ' pad_s' + pad_slot_idx + '_an_' + pad_pin_idx + ' const_' + pad_slot_idx + '_' + pad_pin_idx
                    tcl_lines.append(newline)

        elif 'CONSTANT_SIGNALS' in line:
            smatch = re.match(sprex, line)
            spaces = smatch.group(1)
            for pad_idx in padlist.keys():
                padrec = padlist[pad_idx]
                pad_slot_idx = pad_idx[0]
                pad_pin_idx = pad_idx[1]
                pad_type = padrec[0]
                signal_name = padrec[1]
                if '__in_' in pad_type or '__bi_' in pad_type:
                    slot_num = int(pad_slot_idx)
                    if slot_num >= 0 and slot_num <= 9:
                        side = 'right'
                    else:
                        side = 'left'
                    newline = spaces + 'label_' + side + '_signal const_' + pad_slot_idx + '_' + pad_pin_idx + '    zero ' + signal_name + '_zero'
                    tcl_lines.append(newline)
                    newline = spaces + 'label_' + side + '_signal const_' + pad_slot_idx + '_' + pad_pin_idx + '    one ' + signal_name + '_one'
                    tcl_lines.append(newline)
        else:
            tcl_lines.append(line)

tcl_lines, errors = absorb_fillers(tcl_lines, padlist)
wide_pad_errors += errors

with open(tcl_out_file, 'w') as ofile:
    for line in tcl_lines:
        print(line, file=ofile)

print('Done with generating layout Tcl script')

if wide_pad_errors > 0:
    print('Error:  ' + str(wide_pad_errors) + ' wide pad error(s) (absorb=);  the generated files are not usable.')
    sys.exit(1)

if bad_pad_types > 0:
    print('Error:  ' + str(bad_pad_types) + ' unknown pad type(s) in config.txt;  the generated files are not usable.')
    print('        Valid types are the gf180mcu_ocd_io__bi_*, gf180mcu_ocd_io__in_*, analog_pad_types and custom_pads/ cells.')
    sys.exit(1)

print('Done with generating all files')

sys.exit(0)
