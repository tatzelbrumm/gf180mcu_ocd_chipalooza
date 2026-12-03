# chipalooza_artifacts_testbuilds_2: harness test builds of session h-harness, one folder per build

Combined from the per-build orphan commits (each folder is that build's tree unchanged: gds/, netlist/, lvs/, verilog/, config/, magic_files.tar.xz, logs/, README.md). Split across branches to keep each bundle under 95 MB; the other test builds are on the other `chipalooza_artifacts_testbuilds*` branch.

| folder | per-build commit | what |
|---|---|---|
| `hh_split/` | `bff6b5e` | test build of the split pin-list variant (dropped later) |
| `hh_wide/` | `5ce1d5a` | test build with the wide gutted pads (absorb 4,4) and the art slot |
