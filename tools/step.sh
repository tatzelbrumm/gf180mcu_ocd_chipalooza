#!/bin/bash
# step.sh <name> <cmd...>: run in the clone, log logs/<name>.log, status logs/<name>.status
R=/var/tmp/run8; source $R/tools/env.sh; cd $R/gf180mcu_ocd_chipalooza; n=$1; shift; t0=$(date +%s)
echo "== $n START $(date -u +%T) cmd: $*" > $R/logs/$n.log; "$@" >> $R/logs/$n.log 2>&1; rc=$?
echo "== $n: END $(date -u +%T) rc=$rc seconds=$(( $(date +%s)-t0 ))" | tee -a $R/logs/$n.log > $R/logs/$n.status
