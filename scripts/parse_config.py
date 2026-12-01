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

idxrex = re.compile(r'^s([0-9]+)_an\[([0-9]+)\]:[ \t]+([^ \t]+)[ \t]+([^ \t]+)(?:[ \t]+absorb=([0-9]+),([0-9]+))?[ \t]*$')

# Wide custom pads (optional 4th field "absorb=<lo>,<hi>" of an s<N>_an[k] line):
# the pad takes the room of <lo> filler stripes (10 um each, gf180mcu_ocd_io__fill10)
# on its pad-local low-x side and <hi> on its high-x side.  Its abutment box must
# then be (-10*lo, 0, 75+10*hi, 350) (checked against FIXED_BBOX of its .mag), and
# the spacer runs beside it in gen_padframe.tcl are shortened by as many stripes.
# Without the field a pad must be 75 um wide, as before.
def custom_pad_abutment(cellname):
    for lib in sorted(os.listdir(custom_pads_path)) if os.path.isdir(custom_pads_path) else []:
        magfile = os.path.join(custom_pads_path, lib, 'mag', cellname + '.mag')
        if os.path.isfile(magfile):
            with open(magfile, 'r') as ifile:
                bmatch = re.search(r'^string FIXED_BBOX (-?[0-9]+) (-?[0-9]+) (-?[0-9]+) (-?[0-9]+)', ifile.read(), re.M)
            if bmatch:
                # magscale 1 10 in gf180mcuD: 200 internal units per um
                return tuple(int(x) / 200 for x in bmatch.groups())
    return None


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
            absorb = (int(imatch.group(5) or 0), int(imatch.group(6) or 0))
            if pad_type in custom_pad_types:
                abut = custom_pad_abutment(pad_type)
                want = (-10.0 * absorb[0], 0.0, 75.0 + 10.0 * absorb[1], 350.0)
                if abut != want:
                    print('Error:  custom pad ' + pad_type + ' of s' + slot_index + '_an[' + pin_index + '] has abutment box '
                          + str(abut) + ', but absorb=' + str(absorb[0]) + ',' + str(absorb[1]) + ' needs ' + str(want))
                    bad_pad_types += 1
            elif absorb != (0, 0):
                print('Error:  absorb= is only for custom pads (s' + slot_index + '_an[' + pin_index + '] is ' + pad_type + ')')
                bad_pad_types += 1
            padlist[slot_index, pin_index] = [pad_type, signal_name, absorb]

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

# Shorten the spacer runs beside wide custom pads.  Pad-local low x faces the
# previous spacer run on the bottom and right sides (placed east resp. north,
# rotation 0 resp. 270) and the next one on the top and left sides (rotation
# 180 resp. 90).  A run shared by two wide pads loses the stripes of both.
spacer_trim = {}
placerex = re.compile(r'^place_pad_(bottom|right|top|left)[ \t]+pad_s([0-9]+)_an_([0-9]+)[ \t]')
spacerex = re.compile(r'^place_spacers_(bottom|right|top|left)[ \t]+([0-9]+)')
for k, line in enumerate(tcl_lines):
    pmatch = re.match(placerex, line)
    if not pmatch:
        continue
    side = pmatch.group(1)
    lo, hi = padlist[pmatch.group(2), pmatch.group(3)][2]
    before, after = (lo, hi) if side in ('bottom', 'right') else (hi, lo)
    for trim, rng in ((before, range(k - 1, -1, -1)), (after, range(k + 1, len(tcl_lines)))):
        if trim == 0:
            continue
        j = next(j for j in rng if re.match(spacerex, tcl_lines[j]))
        spacer_trim[j] = spacer_trim.get(j, 0) + trim
for j, trim in spacer_trim.items():
    words = tcl_lines[j].split()
    if len(words) == 2:
        words.append('0')
    tcl_lines[j] = ' '.join(words[:3]) + ' ' + str(trim) + '	;# ' + str(trim) + ' fill10 absorbed by wide pad(s)'

with open(tcl_out_file, 'w') as ofile:
    for line in tcl_lines:
        print(line, file=ofile)

print('Done with generating layout Tcl script')

if bad_pad_types > 0:
    print('Error:  ' + str(bad_pad_types) + ' unknown pad type(s) in config.txt;  the generated files are not usable.')
    print('        Valid types are the gf180mcu_ocd_io__bi_*, gf180mcu_ocd_io__in_*, analog_pad_types and custom_pads/ cells.')
    sys.exit(1)

print('Done with generating all files')

sys.exit(0)
