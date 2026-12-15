# Run 13 journal (UTC)
## 11:19:30  start
Fork main 092d981 cloned; submodules and projects imported (submodules.log, projects.log); slot 16 = gf180_cm_slot16 d5da800 (frozen). Chain 1 (check .. gds-final, then export) started; extraction/LVS/drc-final follow after the export (user: do not stop before lvs-top and drc-final, but export filled/final GDS first).

## 21:08:46  switched to custom_padframe
User decision: custom_padframe (main's parse_config.py rejects the custom pad names). New clone, config.txt, custom_pads updated, see RUN13_CHANGES.md. Chain 1 restarts from check.

## 21:15:25  chain 1 ended: gds-final failed (rc 0, but no final GDS)
projects-gds rc 2: no slot_N.gds in the newest commits of slots 1, 5, 11 (left empty, as the user said); slot 13's GDS found in Top_Design/slot_13.gds (used). gds-prefill rc 0 (255 s) but its GDS has two top cells (OW_$$$CONTEXT_INFO$$$, gf180mcu_ocd_chipalooza); gds-final: fill_all.rb "The layout has multiple top cells" (no final GDS). Cause found: dependencies/slot_14/gds/slot_14.gds at de70179 (2026-12-13) contains a $$$CONTEXT_INFO$$$ cell, which Magic reads as a normal cell (run 5 had slot 14 at ba04b53). No export yet; waiting for the user.

## 23:25:09  slot 14 pinned to 9f1934d, chain 1 restarts from projects-gds

## 23:33:47  chain 1b done, export pushed, chain 2 started
projects-gds rc 2 (slots 1, 5, 11 empty), gds-prefill rc 0 (248 s), gds-final rc 0 (112 s), final GDS gf180mcu_ocd_chipalooza_final.gds.gz 68020212 bytes, sha256 of unpacked a32edcdb…. Pushed chipalooza_artifacts_run13 8dd6cd7 (first version). Chain 2 (extractions, LVS, lvs-top, drc-final) running.

## 01:09:41  container restart; chain 2 resumed
The machine restarted at 01:04:46 UTC (uptime); chain 2 had been killed inside extract-padframe (started 23:35:44, log last written 23:37:37). Earlier steps of chain 2: extract-sch-top, extract-top, extract-sch rc 0; lvs-verilog rc 2 (as Makefile target fails on mismatch); extract-frame, lvs-frame rc 0. Resumed with chain2b.sh from extract-padframe (log pusher restarted). User: do not start the next run yet.

## 01:45:36  snapshot branch pushed
custom_padframe_run13_tree = f8080a9 (part 1 slots 15 and 16 with nested .git archives 7b8d5ac, part 2 the rest f8080a9), taken while extract-padframe was running; a third commit with the later validate/ files follows when chain 2 ends. (First attempt failed: rsync not installed; second stopped after the commits because of pipefail with git log|head; pushed by hand.)

## 01:45:46  second container restart
The machine restarted again at 01:29:41 UTC (uptime -s); chain 2b had been killed inside extract-padframe (started 01:09:41, log last written 01:11:42). Chain 2b started again from extract-padframe; pusher restarted. Cause of the restarts unknown.

## 01:53:53  branch custom_pads_on_main pushed (9bfe610, base main eb7cb7c)
Custom pad class ported from custom_padframe onto main as sources only (parse_config.py, template tcl/v, layout_setup.tcl, gen_xschem_sym.py, two LVS scripts, chipalooza_frame.mag, custom_pads/). Tested in a scratch worktree: make clean-config config padframe wrappers rc 0, no Bad pad type, 32 s16_an_*_ ports and 4 IOPad instances in verilog/gl/gf180mcu_padframe.v (same counts as run 13). padframe.log: gf180mcu_ocd_io__asig_3p3.mag couldn't be read (main's slot 1/2 pads, PDK overlay).

## 01:58:07 container restarted again at 01:51:41, chain 2b killed in extract-padframe (3rd restart). Started chain2c.sh (same steps) and the log pusher.

## 02:03:01 compared custom_pads_on_main generated files with run 13 clone (scratch worktree, removed). Result: slot 16 lines identical; other differences come from main's config.txt pad types (3p3/noesd/5p0_minesd/in_c, not in PDK overlay) and newer main scripts; slot16_wrapper.mag differs (width 280460 vs 256860), not explained.

## 02:40:37 upstream pad overlay /home/user/run13/pdk_overlay_upstream_io built (gf180mcu_ocd_io fead0c4, mag only); test on custom_pads_on_main: old overlay FAIL (18 pads missing), new overlay ALL-PASS. Harness pushed to branch chipalooza_test_harness on the fork.

## 02:48:00 run 13 stopped at user's instruction. Pushed: chipalooza_artifacts_run13 (replaced 8dd6cd7), custom_padframe_run13_tree (part 3), logs.
