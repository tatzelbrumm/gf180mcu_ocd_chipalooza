# SPDX-License-Identifier: Apache-2.0
#
# gen_fill10_rails.tcl:  make gf180mcu_padframe_fill10_rails.mag in the current
# directory from the PDK's gf180mcu_ocd_io__fill10:  the same 10 x 350 um cell
# with only its Metal3, Via3, Metal4, Via4 and Metal5 (the pad ring's supply
# rails), nothing below.  Wide custom pads (config.txt "absorb=", see
# scripts/wide_pads.py) place it in the room of the fill10 cells they replace.
#
# Sourced by gen_padframe.tcl (in magic/) when config.txt declares a wide pad,
# or run on its own from magic/:
#	magic -dnull -noconsole -rcfile <pdk magicrc> ../scripts/gen_fill10_rails.tcl

drc off
crashbackups stop
units microns
snap internal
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
# Device types (the fillers' MOS decoupling capacitors) that "erase" leaves
# in the flattened cell are removed from the saved file.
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
puts stdout "gen_fill10_rails.tcl:  wrote gf180mcu_padframe_fill10_rails.mag"
if {![info exists ::wide_pads_inline]} {quit -noprompt}
