# run 11 drc-final rerun (after the container restart of 3 Dec ~19:35), "scratch only, top-cell name corrected":
# the command of validate/run_klayout_drc_final.sh with -rd topcell=gf180mcu_ocd_chipalooza; KLayout's stdout and the
# lyrdb under /var/tmp/run11/validate (h-harness)
R=/var/tmp/run11; source $R/tools/env.sh; cd $R/gf180mcu_ocd_chipalooza/validate; t0=$(date +%s); V=$R/validate
CMD="klayout -b -zz -r ${PDK_ROOT}/${PDK}/libs.tech/klayout/tech/drc/gf180mcu.drc -rd input=../gds/gf180mcu_ocd_chipalooza_final.gds.gz -rd report=$V/gf180mcu_ocd_chipalooza_final.lyrdb -rd feol=True -rd beol=True -rd conn_drc=True -rd wedge=True -rd run_mode=deep -rd thr=16 -rd topcell=gf180mcu_ocd_chipalooza"
echo "== drc-final (manual, rerun) START $(date -u +%FT%T) cmd: $CMD" > $V/drc-final.log
$CMD >> $V/drc-final.log 2>&1; rc=$?
echo "== drc-final: END $(date -u +%FT%T) rc=$rc seconds=$(( $(date +%s)-t0 ))" | tee -a $V/drc-final.log > $V/drc-final.status
echo DRC_DONE $(date -u +%T) > $V/drc.done
