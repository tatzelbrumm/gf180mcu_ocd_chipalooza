# chipalooza_artifacts_testbuild_hh_wide: test build with the wide gutted pads (absorb 4,4) and the art slot

- **Build:** session h-harness, 1 Dec ~22:30 UTC, scratch clone `/var/tmp/hh_wide/harness` (base commit in `config/BASE_COMMIT.txt`: dc0a6f0, branch wide-custom-pads-cm).
- **Slot 16 package:** local repository commit `58fc860` "test package".
- **Hand changes:** `config/config_vs_base.diff` (config.txt against the base commit); further notes: outputs/wide on sudel_buecher.
- **Content:** gds/ (chip GDS present: gf180mcu_ocd_chipalooza.gds.gz gf180mcu_ocd_chipalooza_final.gds.gz), netlist/ (extracted netlists, where run), lvs/ (netgen outputs written in this build), verilog/ (generated padframe verilog), magic_files.tar.xz (magic/*.mag and custom_io views), config/, logs/ (the run's own logs).
- **Missing, and why:** no chip extraction / chip LVS / DRC; pad-frame LVS only; logs/aborted_B_wrong_package is a discarded attempt.
