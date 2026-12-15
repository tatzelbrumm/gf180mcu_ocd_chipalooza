#!/bin/bash
# run 13, chain 2: extraction, LVS and drc-final (user: do not stop before lvs-top and drc-final).
. /var/tmp/env_run13.sh
S=/var/tmp/run13/run13_step.sh
for s in "extract-sch-top make extract-sch-top" "extract-top make extract-top" "extract-sch make extract-sch" "lvs-verilog make lvs-verilog" "extract-frame make extract-frame" "lvs-frame make lvs-frame" "extract-padframe make extract-padframe" "lvs-padframe make lvs-padframe" "lvs-top make lvs-top"; do set -- $s; n=$1; shift; HINTS=3 $S $n "$@"; done
echo CHAIN2_LVS_DONE $(date -u +%T)
HINTS=4 $S drc-final make drc-final
echo CHAIN2_DONE $(date -u +%T)
