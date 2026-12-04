#!/bin/bash
# finalize12.sh: run 12 drc-final merge + summary; copies into the design repository record and the bundle logs
set -e
R=/var/tmp/run12; V=$R/validate; C=$V/chunks; G=/home/user/gf180_cm_ip__single2diff2single; D=$G/docs/migration/h-harness/run12
n=$(ls $C/*.done | wc -l); echo "pieces done: $n/19"
cd $C; ls_l=$(for x in $(awk '{print $1}' CHUNKS.txt); do if [ -e $x.done ]; then echo $x.lyrdb; fi; done)
python3 -I $R/tools/lyrdb_merge.py $V/gf180mcu_ocd_chipalooza_final.lyrdb $ls_l
python3 -I $G/scripts/harness/drc_summary.py $V/gf180mcu_ocd_chipalooza_final.lyrdb > $V/drc_summary.txt
{ echo "| piece | -rd decks= | rc | seconds | rules executed | result |"; echo "|---|---|---|---|---|---|"
  while read nm sp; do if [ -e $nm.done ]; then echo "| $nm | \`$sp\` | $(grep -o 'rc=[0-9]*' $nm.done | cut -d= -f2) | $(grep -o 'seconds=[0-9]*' $nm.done | cut -d= -f2) | $(grep -c 'Executing rule' $nm.log) | $(grep -o 'DRC RESULT: .*' $nm.log | tail -1) |"; else echo "| $nm | \`$sp\` | — | — | — | **not finished** |"; fi; done < CHUNKS.txt; } > $V/drc_pieces.md
mkdir -p $D/drc; cp $V/drc_summary.txt $V/drc_pieces.md $V/mem.log $D/drc/; xz -9 -c $V/gf180mcu_ocd_chipalooza_final.lyrdb > $D/drc/gf180mcu_ocd_chipalooza_final.lyrdb.xz
head -3 $V/drc_summary.txt; grep -E "slot_16|pad s16" $V/drc_summary.txt || echo "nothing in slot 16 / pad boxes"
