# chipalooza_artifacts_run8_supplement: run 8, pass 1 (pad LEF included: setup_custom.sh dropped LEF ORIGIN, both pads 40 um off)

- **Build:** session h-harness, 2 Dec ~22:50 UTC, scratch clone `/var/tmp/run8/pass1_lef_bbox_clone` (base commit in `config/BASE_COMMIT.txt`: cd187f2, branch absorb-fill10-example).
- **Slot 16 package:** local repository commit `bd2d90e` "slot 16 package = handoff/gf180_cm_slot16 of tatzelbrumm/gf180_cm_ip__single2diff2single claude/h-harness 9a3581e".
- **Hand changes:** `config/config_vs_base.diff` (config.txt against the base commit); further notes: chipalooza_logs run-20261202T2249Z/pass1_lef_bbox on the fork.
- **Content:** gds/ (chip GDS present: gf180mcu_ocd_chipalooza.gds.gz gf180mcu_ocd_chipalooza_final.gds.gz), netlist/ (extracted netlists, where run), lvs/ (netgen outputs written in this build), verilog/ (generated padframe verilog), magic_files.tar.xz (magic/*.mag and custom_io views), config/, logs/ (the run's own logs).
- **Missing, and why:** no extraction / LVS / DRC (not ordered for run 8); the run 8 result (pass 2) is chipalooza_artifacts_run8 817b700 + custom_padframe_run8_tree 7d1b48a (not modified).
