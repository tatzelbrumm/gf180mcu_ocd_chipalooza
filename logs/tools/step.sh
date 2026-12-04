#!/bin/bash
# step.sh <name> <cmd...>: run in the clone, log logs/<name>.log, status logs/<name>.status; skipped when the status
# already says rc=0 (restart-safe; run 12, h-harness)
R=/var/tmp/run12; source $R/tools/env.sh; cd $R/gf180mcu_ocd_chipalooza; n=$1; shift
grep -q " rc=0 " $R/logs/$n.status 2>/dev/null && { echo "skip $n"; exit 0; }
t0=$(date +%s); echo "== $n START $(date -u +%FT%T) cmd: $*" > $R/logs/$n.log; "$@" >> $R/logs/$n.log 2>&1; rc=$?
echo "== $n: END $(date -u +%FT%T) rc=$rc seconds=$(( $(date +%s)-t0 ))" | tee -a $R/logs/$n.log > $R/logs/$n.status
