#!/bin/bash
# SPDX-License-Identifier: Apache-2.0
# Test that a branch of the chipalooza clone generates a padframe with every pad of config.txt in it.
# Runs in a throw-away detached worktree; touches nothing else. Steps run: make clean-config config padframe wrappers.
# usage: test_custom_pads_branch.sh <clone dir> <branch or commit> <PDK_ROOT> <log prefix>
# Checks (each prints PASS/FAIL): the four make steps exit 0; no "Bad pad type" in the config log; every pad type named in
# config.txt as sN_an[k] is placed in magic/gf180mcu_padframe.mag as often as config.txt lists it; no pad cell
# "couldn't be read"; slot 16 ports s16_an_0_* / s16_an_1_* exist in verilog/gl/gf180mcu_padframe.v.
set -uo pipefail
clone=$1; ref=$2; export PDK_ROOT=$3; pre=$4
export PDK=gf180mcuD PDKPATH=$PDK_ROOT/gf180mcuD
wt=$(mktemp -u /var/tmp/wt_padtest_XXXXXX)
git -C "$clone" worktree add --detach "$wt" "$ref" >/dev/null || exit 2
trap 'git -C "$clone" worktree remove --force "$wt"' EXIT
cd "$wt"; fail=0
chk(){ if [ "$2" = ok ]; then echo "PASS $1"; else echo "FAIL $1 ($3)"; fail=1; fi; }
for t in clean-config config padframe wrappers; do make $t > "$pre.$t.log" 2>&1; rc=$?; chk "make $t exit code" $([ $rc = 0 ] && echo ok || echo no) "rc=$rc"; done
chk "no 'Bad pad type' in config log" $(grep -q 'Bad pad type' "$pre.config.log" && echo no || echo ok) "see $pre.config.log"
# pads listed in config.txt vs placed in the padframe layout
awk '/^s[0-9]+_an\[[0-9]+\]:/{print $2}' config.txt | sort | uniq -c | while read n t; do
  fixed=$(grep -cE "^place_pad_[a-z]+[[:space:]]+[A-Za-z0-9_]+[[:space:]]+$t[[:space:]]" scripts/gen_padframe_template.tcl)
  got=$(grep -c "^use $t " magic/gf180mcu_padframe.mag); echo "$t $((n+fixed)) $got"; done > "$pre.padcounts.txt"
while read t want got; do chk "pad $t placed $want times" $([ "$want" = "$got" ] && echo ok || echo no) "placed $got"; done < "$pre.padcounts.txt"
unread=$(grep -h "couldn't be read" "$pre".*.log | grep -i 'io__\|IOPad' | sort -u)
chk "no pad cell unreadable" $([ -z "$unread" ] && echo ok || echo no) "$(echo "$unread" | tr '\n' ';')"
for p in s16_an_0_ s16_an_1_; do c=$(grep -c "$p" verilog/gl/gf180mcu_padframe.v); chk "padframe.v has $p ports" $([ "$c" -gt 0 ] && echo ok || echo no) "count $c"; done
echo "RESULT $([ $fail = 0 ] && echo ALL-PASS || echo FAILED) ($ref, PDK_ROOT=$PDK_ROOT)"
exit $fail
