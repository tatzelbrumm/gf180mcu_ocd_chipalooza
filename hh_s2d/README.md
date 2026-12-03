# chipalooza_artifacts_testbuild_hh_s2d: pad-frame check of the first real input pad (wide) on slot16-wide-gutted-pads

- **Build:** session h-harness, 2 Dec ~04:10 UTC, scratch clone `/var/tmp/hh_s2d/harness` (base commit in `config/BASE_COMMIT.txt`: 7019c7a, branch slot16-wide-gutted-pads).
- **Slot 16 package:** none (pad-frame-only build, no slot_16).
- **Hand changes:** `config/config_vs_base.diff` (config.txt against the base commit); further notes: outputs/real_input_pad on sudel_buecher.
- **Content:** gds/ (chip GDS present: none), netlist/ (extracted netlists, where run), lvs/ (netgen outputs written in this build), verilog/ (generated padframe verilog), magic_files.tar.xz (magic/*.mag and custom_io views), config/, logs/ (the run's own logs).
- **Missing, and why:** no chip GDS (pad-frame steps only), no slot_16.
