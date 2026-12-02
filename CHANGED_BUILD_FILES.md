# Build files changed from Tim's gf180mcu_ocd_chipalooza

Fork `tatzelbrumm/gf180mcu_ocd_chipalooza`. One line per file; `.mag` / `.gds` / `.lef` / `.spice` / custom pad cells are not listed.
Inspect a file: `git diff <before-commit> <branch> -- <file>`. Take a file: `git checkout <branch> -- <file>`.

## A. Branch `wide-custom-pads` against Tim's `main` `fd1c3ba` (generic, for Tim)

| file | status | before (blob at `fd1c3ba`) | after (blob at `wide-custom-pads`) | changed by |
|---|---|---|---|---|
| `README` | modified | ca29731 | 38c1305 | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, gen |
| `config.txt` | modified | ced1506 | e4339ad | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, gen;config.txt: document the optional absorb=<n> field (comment only) |
| `doc/WIDE_CUSTOM_PADS.md` | new | - | bfe7b67 | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, gen;doc/WIDE_CUSTOM_PADS.md: note for the harness maintainer |
| `scripts/gen_fill10_rails.tcl` | new | - | 0698977 | Rails-only fill10 made from the PDK at padframe time, not committed |
| `scripts/make_wide_pad.py` | new | - | 21105d8 | make_wide_pad.py: two counts;  instance the pad instead of copying it |
| `scripts/parse_config.py` | modified | b140a4a | b0f5d28 | Rails-only fill10 made from the PDK at padframe time, not committed;wide_pads.py: two counts per pad, absorb=<lo>,<hi>;  no overlap, no ri;parse_config.py: optional absorb=<n> for wide custom pads |
| `scripts/wide_pads.py` | new | - | 76c6c50 | Rails-only fill10 made from the PDK at padframe time, not committed;wide_pads.py: two counts per pad, absorb=<lo>,<hi>;  no overlap, no ri;parse_config.py: optional absorb=<n> for wide custom pads |

`scripts/parse_config.py` is the only build script of Tim's that changes. Without an `absorb=` field in `config.txt` the generated
`gen_padframe.tcl`, `gf180mcu_padframe.v` and `chipalooza_frame_wrapper.v` are byte-identical to Tim's (checked with `cmp` on `fd1c3ba` and `c66d733` when the branch was built; rerun with `make config` on Tim's `config.txt` and `cmp` against his `scripts/gen_padframe.tcl`).
New files needed by it: `scripts/wide_pads.py` (imported by scripts/parse_config.py), `scripts/gen_fill10_rails.tcl` (sourced by the generated gen_padframe.tcl when a pad has absorb=), `scripts/make_wide_pad.py` (builds a wide pad cell from a 75 um one; not called by make). Not needed by make: `README`, `config.txt` (comment only), `doc/WIDE_CUSTOM_PADS.md`.

## B. Branch `wide-custom-pads-cm` against the fork's `main` `9dcda7e` (Tim's main as merged into the fork; the owner's full setup)

Note: Tim's `main` has moved on since `9dcda7e` (`fd1c3ba` adds his own custom pad fixes in `scripts/setup_custom.sh`,
`scripts/get_project_gds.sh` and the padframe template); section B is against the base the branch is built on.

### B1. Build scripts and config (hand-edited; take these)

| file | status | before (blob at `9dcda7e`) | after (blob at `wide-custom-pads-cm`) | changed by |
|---|---|---|---|---|
| `README` | modified | ca29731 | 38c1305 | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, gen |
| `config.txt` | modified | e4b6cf1 | 4e4b317 | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, gen;Slot 16: wide placeholder pads at absorb=4,4 (155 um), replacing absor;Slot 16: wide placeholder pads, absorb=3 (135 um) |
| `scripts/gen_padframe_template.tcl` | modified | 1625a0c | a5a1ee1 | Custom analog pad types: slot 16 uses gf180_cm_io__asig_in/_out |
| `scripts/gen_xschem_sym.py` | modified | cd7c35e | 8f5c93e | Keep existing symbol pins in place when a pad type adds core signals |
| `scripts/gf180mcu_padframe_template.v` | modified | 8661ace | ed5cabc | Keep existing symbol pins in place when a pad type adds core signals;Apply the fork's pad pin and LVS script fixes |
| `scripts/layout_setup.tcl` | modified | 1e3591f | 63e55a7 | Custom analog pad types: slot 16 uses gf180_cm_io__asig_in/_out |
| `scripts/parse_config.py` | modified | b140a4a | f3d947d | Rails-only fill10 made from the PDK at padframe time, not committed;wide_pads.py: two counts per pad, absorb=<lo>,<hi>;  no overlap, no ri;parse_config.py: optional absorb=<n> for wide custom pads |
| `validate/run_klayout_drc_final.sh` | modified | d39ec77 | 1176043 | Run 3 hand fixes: slot 8 URL typo, drc-final top cell, LVS SRAM spice  |
| `validate/run_lvs_ocd_chipalooza.sh` | modified | 01bd2ea | 5c11621 | Run 3 hand fixes: slot 8 URL typo, drc-final top cell, LVS SRAM spice ;Custom analog pad types: slot 16 uses gf180_cm_io__asig_in/_out;Apply the fork's pad pin and LVS script fixes |
| `validate/run_lvs_padframe.sh` | modified | cc5818d | 7e3fd9a | Custom analog pad types: slot 16 uses gf180_cm_io__asig_in/_out;Apply the fork's pad pin and LVS script fixes |

### B2. Hand-maintained harness core netlists and schematics (slot 16 custom pad pins)

| file | status | before (blob at `9dcda7e`) | after (blob at `wide-custom-pads-cm`) | changed by |
|---|---|---|---|---|
| `validate/lvs/blackboxes.v` | modified | 899ffcf | 44a8197 | Slot 16 custom pad pins in the hand-maintained harness core |
| `validate/lvs/chipalooza_frame.struct.v` | modified | 769f96b | 0cdd5b8 | Slot 16 custom pad pins in the hand-maintained harness core |
| `verilog/gl/gf180mcu_ocd_chipalooza.v` | modified | abac4b6 | fc69f0e | Slot 16 custom pad pins in the hand-maintained harness core |
| `verilog/rtl/chipalooza_frame.v` | modified | bb7fb15 | 34fba85 | Slot 16 custom pad pins in the hand-maintained harness core |
| `verilog/rtl/digital_tb.v` | modified | 721d337 | 83af671 | Slot 16 custom pad pins in the hand-maintained harness core |
| `verilog/rtl/slot16_wrapper.v` | modified | 4529c86 | 811a853 | Slot 16 custom pad pins in the hand-maintained harness core |
| `xschem/chipalooza_frame.sch` | modified | d6ae594 | f2b8801 | Slot 16 custom pad pins in the hand-maintained harness core |
| `xschem/chipalooza_frame.sym` | modified | aa40c2a | 969c19b | Slot 16 custom pad pins in the hand-maintained harness core |
| `xschem/gf180mcu_ocd_chipalooza.sch` | modified | 16a9236 | b8bd9b3 | Slot 16 custom pad pins in the hand-maintained harness core |

### B3. New files the build needs

| file | status | before (blob at `9dcda7e`) | after (blob at `wide-custom-pads-cm`) | changed by |
|---|---|---|---|---|
| `scripts/gen_fill10_rails.tcl` | new | - | 0698977 | Rails-only fill10 made from the PDK at padframe time, not committed |
| `scripts/make_wide_pad.py` | new | - | 21105d8 | make_wide_pad.py: two counts;  instance the pad instead of copying it |
| `scripts/wide_pads.py` | new | - | 76c6c50 | Rails-only fill10 made from the PDK at padframe time, not committed;wide_pads.py: two counts per pad, absorb=<lo>,<hi>;  no overlap, no ri;parse_config.py: optional absorb=<n> for wide custom pads |

### B4. New files not used by any make target (checks and notes)

| file | status | before (blob at `9dcda7e`) | after (blob at `wide-custom-pads-cm`) | changed by |
|---|---|---|---|---|
| `custom_pads/README.md` | new | - | 9d0bc46 | custom_pads/tools: checks for two counts (absorb=<lo>,<hi>);  make_wid;custom_pads/gf180_cm_io: placeholders from digital pads, with the IHP ;custom_pads/gf180_cm_io: placeholder pads for slot 16, with tools |
| `custom_pads/tools/make_custom_placeholders.py` | new | - | 375bdcc | custom_pads/gf180_cm_io: placeholders from digital pads, with the IHP  |
| `custom_pads/tools/pad_abutment_check_custom.tcl` | new | - | eb28811 | custom_pads/tools: checks for two counts (absorb=<lo>,<hi>);  make_wid;custom_pads/tools: wide pads (absorb=<n>) in the checks, make_wide_pad;custom_pads/tools: name the harness fork in full instead of the label  |
| `custom_pads/tools/pad_edge_check.py` | new | - | 5c5e97e | custom_pads/tools: checks for two counts (absorb=<lo>,<hi>);  make_wid;custom_pads/tools: wide pads (absorb=<n>) in the checks, make_wide_pad;custom_pads/gf180_cm_io: placeholders from digital pads, with the IHP  |
| `doc/WIDE_CUSTOM_PADS.md` | new | - | bfe7b67 | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, gen;doc/WIDE_CUSTOM_PADS.md: note for the harness maintainer |

### B5. Generated by make (do not copy; regenerate with `make config padframe wrappers symbols` and the LVS targets)

| file | status | before (blob at `9dcda7e`) | after (blob at `wide-custom-pads-cm`) | changed by |
|---|---|---|---|---|
| `archive/chipalooza_frame_wrapper.v` | modified | 1f1cc1f | c8874fc | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/gen_padframe.tcl` | modified | 6e2413f | 3c62bd8 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new ;Regenerate padframe, slot wrappers, symbols and slot GDS with the cust |
| `archive/gf180mcu_padframe.v` | modified | ade29ea | 2f1d4a6 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new ;Regenerate padframe, slot wrappers, symbols and slot GDS with the cust |
| `archive/slot10_wrapper.sym` | modified | 2ce5ce2 | 655ed39 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot11_wrapper.sym` | modified | 40c669a | 6e8359c | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot12_wrapper.sym` | modified | 36e8733 | 095078b | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot13_wrapper.sym` | modified | 84adc68 | 4f3e781 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot14_wrapper.sym` | modified | 7ddd590 | a038cbb | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot15_wrapper.sym` | modified | f503a5e | 6b4e248 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot16_wrapper.sym` | modified | 68ea28f | cbc3668 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot17_wrapper.sym` | modified | ca8d598 | 2681e34 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot18_wrapper.sym` | modified | f422304 | 6cff17c | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot1_wrapper.sym` | modified | 4a8cbfe | fd2f476 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot2_wrapper.sym` | modified | d3aebf5 | 9c60319 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot3_wrapper.sym` | modified | 53e17ef | aa390aa | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot4_wrapper.sym` | modified | 0b34bdd | 64b4461 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot5_wrapper.sym` | modified | 01cf4dc | 2b3ca25 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot6_wrapper.sym` | modified | b1dcefe | a58156b | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot7_wrapper.sym` | modified | 887117a | b8bbc63 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot8_wrapper.sym` | modified | f4fea86 | 3f63f89 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `archive/slot9_wrapper.sym` | modified | aa17181 | edb6763 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `scripts/gen_padframe.tcl` | modified | 5190250 | d6a3703 | Slot 16: wide placeholder pads at absorb=4,4 (155 um), replacing absor;Slot 16: wide placeholder pads, absorb=3 (135 um);Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `validate/comp_chipalooza_frame.out` | modified | 7bce7c3 | 1b51389 | Slot 16 custom pad pins in the hand-maintained harness core |
| `verilog/gl/chipalooza_frame_wrapper.v` | modified | 1f1cc1f | 6f727cb | Slot 16: wide placeholder pads at absorb=4,4 (155 um), replacing absor;Slot 16: wide placeholder pads, absorb=3 (135 um);Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `verilog/gl/gf180mcu_padframe.v` | modified | ade29ea | bb85050 | Slot 16: wide placeholder pads at absorb=4,4 (155 um), replacing absor;Slot 16: wide placeholder pads, absorb=3 (135 um);Regenerate views with the fixed padframe port order and symbol width |
| `verilog/gl/slot10_wrapper_lvs.v` | modified | 1cd7094 | 3c6823d | Regenerate padframe, slot wrappers, symbols and slot GDS with the cust |
| `verilog/gl/slot16_wrapper_lvs.v` | modified | 3ea0bc4 | 8c1e275 | Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/gf180mcu_padframe.sym` | modified | 66b6d1a | 6a0fa1d | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot10_wrapper.sym` | modified | 2ce5ce2 | 793aaf8 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new ;Regenerate padframe, slot wrappers, symbols and slot GDS with the cust |
| `xschem/slot11_wrapper.sym` | modified | 40c669a | 9324a6b | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot12_wrapper.sym` | modified | 36e8733 | 01a1186 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot13_wrapper.sym` | modified | 84adc68 | c011dd2 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot14_wrapper.sym` | modified | 7ddd590 | 8c88542 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot15_wrapper.sym` | modified | f503a5e | 92472e3 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot16_wrapper.sym` | modified | 68ea28f | 610e5b2 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot17_wrapper.sym` | modified | ca8d598 | d38bed4 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot18_wrapper.sym` | modified | f422304 | 7cd68f9 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot1_wrapper.sym` | modified | 4a8cbfe | 3c4f9f0 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot2_wrapper.sym` | modified | d3aebf5 | a77ce38 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot3_wrapper.sym` | modified | 53e17ef | 8915556 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot4_wrapper.sym` | modified | 0b34bdd | ef25846 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot5_wrapper.sym` | modified | 01cf4dc | 5ac856d | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot6_wrapper.sym` | modified | b1dcefe | abeed48 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot7_wrapper.sym` | modified | 887117a | bf8bce4 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot8_wrapper.sym` | modified | f4fea86 | 77b6a58 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
| `xschem/slot9_wrapper.sym` | modified | aa17181 | 09cc352 | Regenerate views with the fixed padframe port order and symbol width;Regenerate padframe, slot wrappers, symbols and slot GDS with the new  |
