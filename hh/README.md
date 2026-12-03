# chipalooza_artifacts_testbuild_hh: package test build (phases A to C) on custom_padframe with the art slot and 75 um gutted pads

- **Build:** session h-harness, 1 Dec ~17:40 UTC, scratch clone `/var/tmp/hh/harness` (base commit in `config/BASE_COMMIT.txt`: c66d733, branch custom_padframe).
- **Slot 16 package:** local repository commit `ec58da0` "test package".
- **Hand changes:** `config/config_vs_base.diff` (config.txt against the base commit); further notes: sudel_buecher sudelbuecher/logs/migration/h-harness/outputs/phaseA*, phaseB*, phaseC, RUNLOG.md.
- **Content:** gds/ (chip GDS present: gf180mcu_ocd_chipalooza.gds.gz gf180mcu_ocd_chipalooza_final.gds.gz), netlist/ (extracted netlists, where run), lvs/ (netgen outputs written in this build), verilog/ (generated padframe verilog), magic_files.tar.xz (magic/*.mag and custom_io views), config/, logs/ (the run's own logs).
- **Missing, and why:** no chip extraction / chip LVS / DRC (not part of the test build); pad-frame LVS only.
