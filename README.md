# chipalooza_artifacts_run9: quick test build of the package with the slot of migration 912d235b (found the frame-strip short)

- **Build:** session h-harness, 3 Dec ~11:20 UTC, scratch clone `/var/tmp/run9/gf180mcu_ocd_chipalooza` (base commit in `config/BASE_COMMIT.txt`: cd187f2, branch absorb-fill10-example).
- **Slot 16 package:** local repository commit `c34a90e` "test build input: package of claude/h-harness 59ab5b4 (migration 912d235b views), without the output pad LEF (setup_custom.sh drops LEF ORIGIN 40 0)".
- **Hand changes:** `config/config_vs_base.diff` (config.txt against the base commit); further notes: outputs/testbuild_912d235b/RESULTS.md on sudel_buecher.
- **Content:** gds/ (chip GDS present: gf180mcu_ocd_chipalooza.gds.gz), netlist/ (extracted netlists, where run), lvs/ (netgen outputs written in this build), verilog/ (generated padframe verilog), magic_files.tar.xz (magic/*.mag and custom_io views), config/, logs/ (the run's own logs).
- **Missing, and why:** only to gds-prefill (quick build); no final GDS, extraction, LVS, DRC.
