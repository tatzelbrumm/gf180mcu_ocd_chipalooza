#!/bin/bash
# resume.sh: after a container restart, relaunch run 12's driver, its DRC runner (if gds-final is done) and the memory
# logger; each is idempotent (finished steps / pieces skip)
R=/var/tmp/run12
pgrep -f run12/tools/run12.sh >/dev/null || setsid nohup $R/tools/run12.sh >> $R/logs/run12.nohup 2>&1 < /dev/null &
[ -e $R/logs/gdsfinal.done ] && ! pgrep -f run12/tools/drc_chunks.sh >/dev/null && [ ! -e $R/validate/drc.done ] && \
  setsid nohup $R/tools/drc_chunks.sh >> $R/validate/chunks/runner.log 2>&1 < /dev/null &
pgrep -f run12/tools/memlog.sh >/dev/null || setsid nohup $R/tools/memlog.sh > /dev/null 2>&1 < /dev/null &
sleep 1; pgrep -af "run12/tools" | cut -c1-80
