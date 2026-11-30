# Run 5 journal (minesweeping run of custom_padframe c66d733; slot 16 from the hand-over repository gf180_cm_slot16)

Started 2026-11-30 02:36 UTC, same container as runs 3 and 4. Log directory /var/tmp/runs5 (runs 3 and 4: /var/tmp/runs and /var/tmp/runs4, untouched). Clone /home/user/run5/gf180mcu_ocd_chipalooza (single-branch clone of custom_padframe, c66d733). PDK overlay /home/user/run5/pdk_overlay (alpha_misc from RTimothyEdwards/gf180mcu_ocd_alpha at 0597ebd).
Decisions by the user (2026-11-30): slot 16 comes from tatzelbrumm/gf180_cm_slot16 (s16_source), commit 0033b252f692557745f122a4a7292470979a73c6 of main; newest commit of every other project (their s<N>_version lines are "- -", so make projects takes the branch tip); scope as run 4 (every step except lvs-top and drc-final); slot 13 stays empty; results to chipalooza_artifacts_run5 and custom_padframe_run5_tree (new branches; never an existing one); runs 3 and 4 and their branches are not touched; the Stop hook stays.
Purpose: first harness run with the hand-over repository as the slot 16 source (no hand copy of slot_16.gds), and with the Aloisius art cell without NDMY and with its drawn COMP/Pplus grid. Question to answer after gds-final: where does the fill put dummies in the art boxes.
Tools: run_step.sh copied to /var/tmp/run5/run_step5.sh with two lines changed (env file /var/tmp/env_run5.sh, log directory /var/tmp/runs5); the original is untouched.


## 02:5x UTC  chain 1 done; fill result; first push
Chain 1 (through extract-sch-top) done 02:45:06. slot16-check.log: dependencies/slot_16 at 0033b252f692, one candidate final/gds/slot_16.gds, blob a17433f89b6f (as pinned). user_projects.tcl places slot_16/final/gds/slot_16.gds from the hand-over repository (same 7 slots as run 4: 2, 4, 6, 7, 15, 16, 17). projects rc 2 (slot 13, as before); projects-gds rc 2 (slots without GDS, as before); gds-prefill 276 s and gds-final 116 s, rc 0.
Fill measured in the final GDS (slot_16 placed at 375.76, 1755.65 um): Aloisius box 6936 drawn COMP squares + Pplus present, 0 COMP dummy and 0 dummy shapes on any layer, no NDMY; text box: 5 COMP dummy squares touching it (94.8 um2 inside), 2 NDMY tiles.
Pushed chipalooza_artifacts_run5 8867432 (first version: GDS, Magic files, cells.tsv, config, user_projects.tcl, RUN5_CHANGES.md). Chain 2 (extraction steps) running.

## 03:3x UTC  run 5 finished and published
All steps except lvs-top and drc-final done; results in the pack branch results/RUN5_RESULTS.md. Compared with run 4: same step outcomes, comparison outputs byte-identical (frame, padframe), lvs-verilog comp.out identical, extract-top 13126 errors as before, layout netlist identical in content (slot wrappers are abstract in extract-top, so the COMP grid in aloisius_art is not extracted). Fill: Aloisius box 0 dummy shapes of any layer; text box 5 COMP dummy squares touching (94.8 um2), as in run 4.
Published: chipalooza_artifacts_run5 6d3d687 (second version, replaced 8867432 by a lease-protected force push; runs 3 and 4 branches untouched at 4639443 and cf76c7b); custom_padframe_run5_tree a67215b (two commits on custom_padframe c66d733; run 3 and 4 snapshots untouched). The run 5 log pusher is stopped after a final push of this entry.

## 2026-11-30 04:03 UTC  lvs-top and drc-final (user: "continue with the lvs-top and drc-final steps, while I take a break")
Same clone, same overlay, same log directory. Order: lvs-top (43 s in run 3), then drc-final (16879 s in run 3). The log pusher of this run is restarted so the logs reach chipalooza_logs (same run folder). When both are done: results added to chipalooza_artifacts_run5 (replacing 6d3d687 with a superset, lease-protected) and as a third commit to custom_padframe_run5_tree; the user is notified.

## 04:05 UTC  lvs-top done, drc-final started
lvs-top: rc 0, 27 s, "Netlists do not match"; validate/comp_gf180mcu_ocd_chipalooza.out has no line differing from run 3's comp_gf180mcu_ocd_chipalooza.out after removing the clone paths (35 mismatch lines in both, grep -i). drc-final started 04:04:30 UTC (run 3: 16879 s, i.e. about 4 h 41 min).

## 08:50 UTC  run 5 finished
drc-final: rc 0, 16120 s (04:04:30 - 08:33:10 UTC), 3289 violations in 17 rules, same per-rule counts as run 3 (cell names differ where other slots were renamed). Published: chipalooza_artifacts_run5 -> b648d13 (replaced 6d3d687, same lease-protected push), custom_padframe_run5_tree -> 7745447 (normal push, third commit with validate/ files). Rule times: results/drc_final_rule_times.txt in the artifacts branch.
