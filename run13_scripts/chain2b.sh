#!/bin/bash
# run 13, chain 2b: the container restarted at 2026-12-15 01:04:46 UTC and killed chain 2 inside extract-padframe (started 23:35:44); resumes there.
. /var/tmp/env_run13.sh
S=/var/tmp/run13/run13_step.sh
for s in "extract-padframe make extract-padframe" "lvs-padframe make lvs-padframe" "lvs-top make lvs-top"; do set -- $s; n=$1; shift; HINTS=3 $S $n "$@"; done
echo CHAIN2_LVS_DONE $(date -u +%T)
HINTS=4 $S drc-final make drc-final
echo CHAIN2_DONE $(date -u +%T)
