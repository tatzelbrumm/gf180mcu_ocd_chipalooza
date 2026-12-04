#!/bin/bash
# run 11 drc-final in restart-safe pieces (h-harness, 4 Dec, after three container restarts killed whole-chip runs):
# the command of drc_manual2.sh (topcell gf180mcu_ocd_chipalooza, deep, thr 16) with -rd decks=<spec>, one KLayout per
# line of validate/chunks/CHUNKS.txt (name spec), two at a time; a finished piece leaves chunks/<name>.lyrdb + .done
# and is skipped when this script is run again. The 19 specs select the 177 decks of "all" exactly once
# (validate/deck_select.txt, tools/deck_select_check.rb).
R=/var/tmp/run11; source $R/tools/env.sh; V=$R/validate; C=$V/chunks
one () { n=$1; s=$2; [ -e $C/$n.done ] && { echo "$(date -u +%T) skip $n"; return; }
  cd $R/gf180mcu_ocd_chipalooza/validate; t0=$(date +%s); echo "$(date -u +%T) start $n ($s)"
  klayout -b -zz -r ${PDK_ROOT}/${PDK}/libs.tech/klayout/tech/drc/gf180mcu.drc -rd input=../gds/gf180mcu_ocd_chipalooza_final.gds.gz \
    -rd report=$C/$n.part.lyrdb -rd feol=True -rd beol=True -rd conn_drc=True -rd wedge=True -rd run_mode=deep -rd thr=16 \
    -rd topcell=gf180mcu_ocd_chipalooza -rd decks=$s > $C/$n.log 2>&1; rc=$?
  if [ $rc = 0 ] && [ -s $C/$n.part.lyrdb ]; then mv $C/$n.part.lyrdb $C/$n.lyrdb; echo "rc=0 seconds=$(( $(date +%s)-t0 )) end=$(date -u +%FT%T)" > $C/$n.done; fi
  echo "$(date -u +%T) end $n rc=$rc seconds=$(( $(date +%s)-t0 ))"; }
export -f one; export R V C PDK_ROOT PDK
echo "== drc_chunks START $(date -u +%FT%T)"
xargs -P 2 -L 1 bash -c 'one "$0" "$1"' < $C/CHUNKS.txt
n=$(ls $C/*.done 2>/dev/null | wc -l); echo "== drc_chunks END $(date -u +%FT%T) done=$n/$(wc -l < $C/CHUNKS.txt)"
[ $n = $(wc -l < $C/CHUNKS.txt) ] && echo "ALL_DONE $(date -u +%T)" > $V/drc.done
