# chipalooza_artifacts_testbuilds: harness test builds of session h-harness, one folder per build

Combined from the per-build orphan commits (each folder is that build's tree unchanged: gds/, netlist/, lvs/, verilog/, config/, magic_files.tar.xz, logs/, README.md). Split across branches to keep each bundle under 95 MB; the other test builds are on the other `chipalooza_artifacts_testbuilds*` branch.

| folder | per-build commit | what |
|---|---|---|
| `hh/` | `ac20558` | package test build (phases A to C) on custom_padframe with the art slot and 75 um gutted pads |
| `hh_s2d/` | `d58ddae` | pad-frame check of the first real input pad (wide) on slot16-wide-gutted-pads |
| `hh_s2d2/` | `71f9d29` | pad-frame check of the real input pad on wide-custom-pads-cm fed8813 |
| `hh_both/` | `a7659be` | pad-frame check of both real wide pads on wide-custom-pads-cm ba94c12 (before run 7) |
