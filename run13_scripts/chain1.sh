#!/bin/bash
# run 13, chain 1: steps up to and including gds-final (the user then gets the exported files before the extraction/LVS/DRC steps).
# submodules and projects were done by hand before this chain (see RUN13_CHANGES.md).
. /var/tmp/env_run13.sh
C=/home/user/run13/gf180mcu_ocd_chipalooza; S=/var/tmp/run13/run13_step.sh
for s in "check make check" "clean-config make clean-config" "config make config"; do set -- $s; n=$1; shift; HINTS=3 $S $n "$@"; done
grep -q -i "bad pad\|^Error" /var/tmp/runs13/config.log && { echo "CONFIG FAILED (bad pad / error), chain stopped"; exit 1; }
for s in "padframe make padframe" "wrappers make wrappers" "symbols make symbols" "gds-slots make gds-slots" "user-id make user-id"; do set -- $s; n=$1; shift; HINTS=3 $S $n "$@"; done
cd $C
{ echo "dependencies/slot_16 HEAD: $(git -C dependencies/slot_16 rev-parse HEAD)"; echo "origin: $(git -C dependencies/slot_16 config --get remote.origin.url)"
  echo "slot_16.gds candidates:"; find dependencies/slot_16 -path dependencies/slot_16/.git -prune -o \( -name "slot_16.gds" -o -name "slot_16.gds.gz" \) -print
  echo "md5 of final/gds/slot_16.gds: $(md5sum < dependencies/slot_16/final/gds/slot_16.gds)"; } > /var/tmp/runs13/slot16-check.log 2>&1
cat /var/tmp/runs13/slot16-check.log
[ "$(git -C dependencies/slot_16 rev-parse HEAD)" = d5da80011c455b9f32a1eb98b2c14fc85a1ab24c ] && [ "$(md5sum < dependencies/slot_16/final/gds/slot_16.gds | cut -c1-32)" = 7ca0de4ab8ed755a7909422f9c0f8d12 ] || { echo "SLOT16 CHECK FAILED, chain stopped"; exit 1; }
for s in "projects-gds make projects-gds" "gds-prefill make gds-prefill" "gds-final make gds-final"; do set -- $s; n=$1; shift; HINTS=3 $S $n "$@"; done
echo CHAIN1_DONE $(date -u +%T)
