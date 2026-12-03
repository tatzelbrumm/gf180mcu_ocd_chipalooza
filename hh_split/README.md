# chipalooza_artifacts_testbuild_hh_split: test build of the split pin-list variant (dropped later)

- **Build:** session h-harness, 1 Dec ~18:05 UTC, scratch clone `/var/tmp/hh_split/harness` (base commit in `config/BASE_COMMIT.txt`: c66d733, branch custom_padframe).
- **Slot 16 package:** local repository commit `3f67022` "test package".
- **Hand changes:** `config/config_vs_base.diff` (config.txt against the base commit); further notes: outputs/split_variant on sudel_buecher.
- **Content:** gds/ (chip GDS present: gf180mcu_ocd_chipalooza.gds.gz gf180mcu_ocd_chipalooza_final.gds.gz), netlist/ (extracted netlists, where run), lvs/ (netgen outputs written in this build), verilog/ (generated padframe verilog), magic_files.tar.xz (magic/*.mag and custom_io views), config/, logs/ (the run's own logs).
- **Missing, and why:** no chip extraction / chip LVS / DRC; pad-frame LVS only.
