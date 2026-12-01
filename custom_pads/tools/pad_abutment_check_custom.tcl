# SPDX-License-Identifier: Apache-2.0
# pad_abutment_check_custom.tcl --- extension of sudelbuecher/harness_tools/pad_abutment_check.tcl (harness fork tatzelbrumm/gf180mcu_ocd_chipalooza, branch sudel_buecher).
# 1. First-call abutment box of every gf180mcu_ocd_io__* pad cell AND of every custom pad *.mag in $CUSTOM_PAD_DIRS, read
#    the way scripts/gen_padframe_template.tcl reads it (getcell, identify, `instance list abutment`, units microns).
# 2. For each custom pad: its abutment box must equal that of gf180mcu_ocd_io__asig_5p0 (75 x 350 um), or be widened by
#    whole fill10 stripes on either side (wide pads, config.txt absorb=), and it must have
#    the ports DVDD DVSS VDD VSS and a bond pad port pad (or PAD); its other ports are listed (the core-side pins).
# usage: CUSTOM_PAD_DIRS="<dir> ..." PDK_ROOT=... PDK=gf180mcuD magic -dnull -noconsole \
#            -rcfile $PDK_ROOT/$PDK/libs.tech/magic/$PDK.magicrc pad_abutment_check_custom.tcl
# Prints ABUT <cell>: <box>, PORTS <cell>: <list>, CUSTOM_OK/CUSTOM_BAD <cell> <reason>, and a summary line
# ABUT_SUMMARY pads <n> empty <n> custom <n> custom_bad <n>.
drc off
crashbackups stop
units microns
set dirs {}
if {[info exists env(CUSTOM_PAD_DIRS)]} {set dirs $env(CUSTOM_PAD_DIRS)}
foreach d $dirs {addpath $d}
set files [lsort [glob $env(PDK_ROOT)/$env(PDK)/libs.ref/gf180mcu_ocd_io/mag/gf180mcu_ocd_io__*.mag]]
set custom {}
# *_rails.mag are the rails-only filler stripes of the wide pads, not pads
foreach d $dirs {foreach f [lsort [glob -nocomplain $d/*.mag]] {lappend files $f; if {![string match *_rails [file rootname [file tail $f]]]} {lappend custom [file rootname [file tail $f]]}}}
# Ports read from the .mag text (label line followed by its "port <index> <dirs> <class> <use>" line).
# (Magic's own "port first/last" returned empty strings for these GDS-backed pad views in Magic 8.3.706.)
proc ports_of {f} {
    set fh [open $f r]; set lines [split [read $fh] "\n"]; close $fh
    set out {}; set prev {}
    foreach l $lines {
        if {[regexp {^port\s+(\d+)\s+(\S+)\s+(\S+)\s+(\S+)} $l -> idx dirs cls use] && [regexp {^[fr]label\s} $prev]} {
            lappend out [list [lindex $prev end] $idx $cls $use]
        }
        set prev $l
    }
    return [lsort -unique $out]
}
array set path {}
foreach f $files {set path([file rootname [file tail $f]]) $f}
set n 0; set empty {}; array set abut {}
foreach f $files {
    set c [file rootname [file tail $f]]
    load abut_test_$n -silent
    box values 0 0 0 0
    getcell $c
    identify pad_$n
    set a [instance list abutment pad_$n]
    if {[string trim $a] eq ""} {lappend empty $c}
    set abut($c) $a
    puts "ABUT $c: $a"
    incr n
}
set ref gf180mcu_ocd_io__asig_5p0
set refports [ports_of $path($ref)]
puts "PORTS $ref: $refports"
set bad 0
foreach c $custom {
    set p [ports_of $path($c)]
    puts "PORTS $c: $p"
    set why {}
    # A wide pad (config.txt absorb=<lo>,<hi>, custom_pads/tools/make_wide_pad.py) has the abutment box
    # (-10*lo, 0, 75+10*hi, 350): whole fill10 stripes on either side of the 75 x 350 pad.
    # (read from FIXED_BBOX in the .mag: "instance list abutment" is relative to where getcell put the cell)
    set fh [open $path($c) r]; set txt [read $fh]; close $fh
    if {[regexp -line {^string FIXED_BBOX (-?\d+) (-?\d+) (-?\d+) (-?\d+)} $txt -> ax0 ay0 ax1 ay1]} {
        # magscale 1 10: 200 internal units per um
        foreach v {ax0 ay0 ax1 ay1} {set $v [expr {[set $v] / 200.0}]}
    } else {lassign $abut($c) ax0 ay0 ax1 ay1}
    set lo [expr {-$ax0 / 10.0}]; set hi [expr {($ax1 - 75) / 10.0}]
    if {$ay0 != 0 || $ay1 != 350 || $lo < 0 || $hi < 0 || $lo != int($lo) || $hi != int($hi)} {
        lappend why "abutment $abut($c) is not (-10*lo, 0, 75+10*hi, 350)"
    } elseif {$lo > 0 || $hi > 0} {puts "WIDE $c absorbs [expr int($lo)] + [expr int($hi)] fill10"}
    set names {}
    foreach q $p {lappend names [lindex $q 0]}
    foreach r {DVDD DVSS VDD VSS} {if {[lsearch -exact $names $r] < 0} {lappend why "no port $r"}}
    if {[lsearch -exact $names pad] < 0 && [lsearch -exact $names PAD] < 0} {lappend why "no port pad"}
    foreach q $p {if {[lindex $q 2] eq "" || [lindex $q 3] eq ""} {lappend why "port [lindex $q 0] has no class/use"}}
    if {[llength $why]} {puts "CUSTOM_BAD $c [join $why {; }]"; incr bad} else {puts "CUSTOM_OK $c"}
}
puts "ABUT_SUMMARY pads $n empty [llength $empty] $empty custom [llength $custom] custom_bad $bad"
quit -noprompt
