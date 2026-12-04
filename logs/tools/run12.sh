#!/bin/bash
# run12.sh: harness run 12 (h-harness, task V row 9), resumable: rerun after a container restart, finished steps skip.
# Base Tim's main 76eea2f (only config.txt changed since run 11's fd1c3ba); slot 16 = gf180_cm_slot16 main 914eea3.
R=/var/tmp/run12; S=$R/tools/step.sh; C=$R/gf180mcu_ocd_chipalooza; F=$R/fixes; L=$R/logs
once () { [ -e $L/$1.applied ] || { eval "$2" > $L/$1.applied.log 2>&1 && date -u +%FT%T > $L/$1.applied; }; }
echo "== run12 (re)start $(date -u +%FT%T) uptime $(cut -d. -f1 /proc/uptime)s" >> $L/run12.out
$S submodules git submodule update --init
for st in projects setup-custom check clean-config config padframe wrappers symbols gds-slots user-id projects-gds gds-prefill gds-final; do $S $st make $st; done
echo GDSFINAL_DONE $(date -u +%T) > $L/gdsfinal.done
# drc-final in 19 deck groups (run 11's restart-safe method), in parallel with the extraction
pgrep -f run12/tools/drc_chunks.sh >/dev/null || setsid nohup $R/tools/drc_chunks.sh >> $R/validate/chunks/runner.log 2>&1 < /dev/null &
# item 3: locking patch (as run 11), then extract-top
once locking "cd $C && git apply $F/PATCH_extract_top_locking.patch && git diff -- magic/run_extract_chipalooza_top.sh > $L/locking_patch_applied.diff"
$S extract-top make extract-top
# lvs-top as committed (the overlay supplies the SRAM cdl/, run 11 item 6): shows where Tim's flow stops
$S lvs-top_as_committed make lvs-top
# item 5: the PDK's gf180mcu_ocd_io.spice where the LVS scripts read it
once ocd_io "mkdir -p $C/netlist/schematic && cp /foss/pdks/gf180mcuD/libs.ref/gf180mcu_ocd_io/spice/gf180mcu_ocd_io.spice $C/netlist/schematic/gf180mcu_ocd_io.spice && md5sum $C/netlist/schematic/gf180mcu_ocd_io.spice"
$S lvs-top_with_ocd_io make lvs-top
# item 7: option A (fork LVS fixes, scratch only)
once optionA "cd $C && cp verilog/gl/gf180mcu_padframe.v $L/gf180mcu_padframe.v.before_A && git apply $F/lvs_scripts.patch && git apply --include=scripts/gf180mcu_padframe_template.v $F/pad_pins.patch && python3 -I $F/rename_pad_pins.py verilog/gl/gf180mcu_padframe.v && git apply $F/sram_spice_path_222528f.patch && git diff > $L/A_applied.diff"
$S lvs-top.A make lvs-top
# item 8: A+ = A + the delivered pads' spice (gf180_cm_slot16 914eea3), one run, then back to A
P=$C/dependencies/slot_16/pads
once Aplus "cd $C && cp validate/run_lvs_ocd_chipalooza.sh $L/run_lvs_ocd_chipalooza.sh.A && python3 -I $R/tools/aplus.py validate/run_lvs_ocd_chipalooza.sh $P/gf180mcu_IOPadSingle2Diff/gf180mcu_IOPadSingle2Diff.spice $P/gf180mcu_IOPadDiff2Single/gf180mcu_IOPadDiff2Single.spice && (diff $L/run_lvs_ocd_chipalooza.sh.A validate/run_lvs_ocd_chipalooza.sh > $L/Aplus_applied.diff; true)"
$S lvs-top.Aplus make lvs-top
once backtoA "cp $L/run_lvs_ocd_chipalooza.sh.A $C/validate/run_lvs_ocd_chipalooza.sh"
for st in extract-padframe lvs-padframe; do $S $st make $st; done
echo CHAIN_DONE $(date -u +%T) > $L/chain.done
