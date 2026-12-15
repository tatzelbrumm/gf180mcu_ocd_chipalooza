#!/bin/bash
set -euo pipefail
. /var/tmp/env_run13.sh
C=/home/user/run13/gf180mcu_ocd_chipalooza; P=/var/tmp/pack_run13; T=$SB/harness_tools
rm -rf $P; mkdir -p $P/fixes $P/results
$T/gds_pack.sh $C/gds/gf180mcu_ocd_chipalooza_final.gds.gz $P/final_gds
$T/gds_pack.sh $C/gds/gf180mcu_ocd_chipalooza.gds.gz $P/prefill_gds
( cd $C && tar -c magic/*.mag archive/*.mag 2>/dev/null | xz -6 -T0 > $P/mag_files.tar.xz )
zcat $C/gds/gf180mcu_ocd_chipalooza_final.gds.gz > /var/tmp/run13/final_for_hash.gds
python3 -I $T/cell_hashes.py /var/tmp/run13/final_for_hash.gds $P/cells.tsv; rm -f /var/tmp/run13/final_for_hash.gds
cp $C/config.txt $P/config.txt.run13; cp $C/scripts/user_projects.tcl $P/user_projects.tcl
git -C $C rev-parse HEAD > $P/BASE_COMMIT.txt
cp /var/tmp/runs13/RUN13_CHANGES.md $P/fixes/
cp /var/tmp/runs13/failed_slot14_de70179/slot16-check.log $P/results/slot16-check.log
echo PACK13_DONE $(date -u +%T)
