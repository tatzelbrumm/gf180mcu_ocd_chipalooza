#!/bin/bash
# usage: run13_step.sh <name> <command...>   runs from the run 13 clone through run_step13.sh, prints status and error hints
. /var/tmp/env_run13.sh; cd /home/user/run13/gf180mcu_ocd_chipalooza
n=$1; shift; rm -f /var/tmp/runs13/$n.status
/var/tmp/run13/run_step13.sh $n "$@" > /dev/null 2>&1
echo "== $n: $(grep ^END /var/tmp/runs13/$n.status)"
grep -n -i 'error\|fatal\|not found\|No such\|cannot\|couldn.t be read\|Bad pad' /var/tmp/runs13/$n.log | grep -v 'placed on top of itself' | head -${HINTS:-4} | cut -c1-200
