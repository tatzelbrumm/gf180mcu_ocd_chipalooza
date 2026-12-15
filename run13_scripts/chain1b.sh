#!/bin/bash
# run 13, chain 1b: after pinning slot 14 to 9f1934d. projects-gds .. gds-final, then a check that the final GDS exists.
. /var/tmp/env_run13.sh
C=/home/user/run13/gf180mcu_ocd_chipalooza; S=/var/tmp/run13/run13_step.sh
for s in "projects-gds make projects-gds" "gds-prefill make gds-prefill" "gds-final make gds-final"; do set -- $s; n=$1; shift; HINTS=3 $S $n "$@"; done
ls -la $C/gds/*final* 2>&1 | tail -3
[ -s $C/gds/gf180mcu_ocd_chipalooza_final.gds.gz ] || { echo "FINAL GDS MISSING, chain stopped"; exit 1; }
echo CHAIN1_DONE $(date -u +%T)
