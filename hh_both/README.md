# chipalooza_artifacts_testbuild_hh_both: pad-frame check of both real wide pads on wide-custom-pads-cm ba94c12 (before run 7)

- **Build:** session h-harness, 2 Dec ~10:30 UTC, scratch clone `/var/tmp/hh_both/harness` (base commit in `config/BASE_COMMIT.txt`: ba94c12, branch wide-custom-pads-cm).
- **Slot 16 package:** none (pad-frame-only build, no slot_16).
- **Hand changes:** `config/config_vs_base.diff` (config.txt against the base commit); further notes: RUNLOG.md 2 Dec on sudel_buecher.
- **Content:** gds/ (chip GDS present: none), netlist/ (extracted netlists, where run), lvs/ (netgen outputs written in this build), verilog/ (generated padframe verilog), magic_files.tar.xz (magic/*.mag and custom_io views), config/, logs/ (the run's own logs).
- **Missing, and why:** no chip GDS (pad-frame steps only), no slot_16.
