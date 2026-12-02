set layout [readnet spice $project.lvs.spice]
set schem  [readnet verilog ../verilog/slot_15.v]
readnet spice ../xschem/fstx/simulation/fstx_test.spice $schem
readnet spice ../xschem/misc/simulation/asw_5v0.spice $schem
lvs "$layout $project" "$schem $project" $::env(PDK_ROOT)/$::env(PDK)/libs.tech/netgen/$::env(PDK)_setup.tcl lvs.report -blackbox

