# Run 5 journal (minesweeping run of custom_padframe c66d733; slot 16 from the hand-over repository gf180_cm_slot16)

Started 2026-11-30 02:36 UTC, same container as runs 3 and 4. Log directory /var/tmp/runs5 (runs 3 and 4: /var/tmp/runs and /var/tmp/runs4, untouched). Clone /home/user/run5/gf180mcu_ocd_chipalooza (single-branch clone of custom_padframe, c66d733). PDK overlay /home/user/run5/pdk_overlay (alpha_misc from RTimothyEdwards/gf180mcu_ocd_alpha at 0597ebd).
Decisions by the user (2026-11-30): slot 16 comes from tatzelbrumm/gf180_cm_slot16 (s16_source), commit 0033b252f692557745f122a4a7292470979a73c6 of main; newest commit of every other project (their s<N>_version lines are "- -", so make projects takes the branch tip); scope as run 4 (every step except lvs-top and drc-final); slot 13 stays empty; results to chipalooza_artifacts_run5 and custom_padframe_run5_tree (new branches; never an existing one); runs 3 and 4 and their branches are not touched; the Stop hook stays.
Purpose: first harness run with the hand-over repository as the slot 16 source (no hand copy of slot_16.gds), and with the Aloisius art cell without NDMY and with its drawn COMP/Pplus grid. Question to answer after gds-final: where does the fill put dummies in the art boxes.
Tools: run_step.sh copied to /var/tmp/run5/run_step5.sh with two lines changed (env file /var/tmp/env_run5.sh, log directory /var/tmp/runs5); the original is untouched.


## 02:5x UTC  chain 1 done; fill result; first push
Chain 1 (through extract-sch-top) done 02:45:06. slot16-check.log: dependencies/slot_16 at 0033b252f692, one candidate final/gds/slot_16.gds, blob a17433f89b6f (as pinned). user_projects.tcl places slot_16/final/gds/slot_16.gds from the hand-over repository (same 7 slots as run 4: 2, 4, 6, 7, 15, 16, 17). projects rc 2 (slot 13, as before); projects-gds rc 2 (slots without GDS, as before); gds-prefill 276 s and gds-final 116 s, rc 0.
Fill measured in the final GDS (slot_16 placed at 375.76, 1755.65 um): Aloisius box 6936 drawn COMP squares + Pplus present, 0 COMP dummy and 0 dummy shapes on any layer, no NDMY; text box: 5 COMP dummy squares touching it (94.8 um2 inside), 2 NDMY tiles.
Pushed chipalooza_artifacts_run5 8867432 (first version: GDS, Magic files, cells.tsv, config, user_projects.tcl, RUN5_CHANGES.md). Chain 2 (extraction steps) running.
