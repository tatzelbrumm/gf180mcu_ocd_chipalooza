set layout [readnet spice $project.lvs.spice]
set schem  [readnet spice /dev/null]
readnet spice ../xschem/fstx/simulation/fstx_test.spice $schem
readnet spice ../xschem/misc/simulation/asw_5v0.spice $schem
readnet spice ../xschem/pll/simulation/pll.spice $schem
readnet spice ../xschem/pll/simulation/clk_div8.spice $schem
readnet spice ../xschem/buf/simulation/testbuffer.spice $schem
readnet spice $::env(PDK_ROOT)/$::env(PDK)/libs.ref/gf180mcu_fd_sc_mcu9t5v0/spice/gf180mcu_fd_sc_mcu9t5v0.spice $schem
readnet verilog ../verilog/$project.v $schem
lvs "$layout $project" "$schem $project" $::env(PDK_ROOT)/$::env(PDK)/libs.tech/netgen/$::env(PDK)_setup.tcl lvs.report -blackbox

