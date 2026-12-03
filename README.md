# chipalooza_artifacts_run7_supplement: run 7, first attempt (slot of claude/h-harness c35f07d), superseded within run 7

- **Build:** session h-harness, 2 Dec ~10:37 UTC, scratch clone `/var/tmp/run7_aborted_slot_c35f07d/gf180mcu_ocd_chipalooza` (base commit in `config/BASE_COMMIT.txt`: ba94c12, branch wide-custom-pads-cm).
- **Slot 16 package:** local repository commit `2d673fd` "slot 16 package = handoff/gf180_cm_slot16 of tatzelbrumm/gf180_cm_ip__single2diff2single claude/h-harness c35f07d".
- **Hand changes:** `config/config_vs_base.diff` (config.txt against the base commit); further notes: run 7 RUN7_CHANGES.md item 5 (fork chipalooza_logs run-20261202T1054Z).
- **Content:** gds/ (chip GDS present: gf180mcu_ocd_chipalooza.gds.gz gf180mcu_ocd_chipalooza_final.gds.gz), netlist/ (extracted netlists, where run), lvs/ (netgen outputs written in this build), verilog/ (generated padframe verilog), magic_files.tar.xz (magic/*.mag and custom_io views), config/, logs/ (the run's own logs).
- **Missing, and why:** no LVS outputs or DRC from this attempt; the run 7 result is chipalooza_artifacts_run7 016603c + custom_padframe_run7_tree 19f03e1 (not modified).
