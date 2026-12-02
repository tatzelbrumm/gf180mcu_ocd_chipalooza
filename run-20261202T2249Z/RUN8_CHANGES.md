# Run 8: every change made by hand (session h-harness)

Launch point: fork branch `absorb-fill10-example` `cd187f2` (Tim's `main` `fd1c3ba` + `scripts/parse_config.py` absorb
support `c000f5a` + the example `config.txt`). Fresh clone, `/var/tmp/run8/gf180mcu_ocd_chipalooza`. Steps from
`tools/chain.sh` (the order of `make all` up to `gds-final`, plus `check` and `symbols`); `drc-final`, `lvs-top` and every
extraction / LVS step omitted (coordinator's instruction).

| # | change | why |
|---|---|---|
| 1 | `config.txt`: `s16_source` -> `file:///var/tmp/run8/gf180_cm_slot16` (a LOCAL repository); `s16_an[0]` / `s16_an[1]` pad type `gf180_cm_io__asig_in` / `gf180_cm_io__asig_out` -> `gf180mcu_IOPadSingle2Diff` / `gf180mcu_IOPadDiff2Single`, `absorb=4,4` kept (`logs/config_s16.diff`) | real slot and real pads; `tatzelbrumm/gf180_cm_slot16` still has placeholders and is not pushed to |
| 2 | local repository `gf180_cm_slot16`: `bd2d90e` = package `handoff/gf180_cm_slot16` of `claude/h-harness` `9a3581e` (slot_16 of migration `457c21d` = l2-slot `7a1a93e`, control row from the schematic; pads as run 7); `4c5daa6` = the same without the two pad `.lef` files (used by pass 2) | item 3 |
| 3 | pass 1 (with the pad LEF) archived in `logs/pass1_lef_bbox/`, rerun from a fresh clone (pass 2) | `scripts/setup_custom.sh` annotates the pad with its LEF after setting FIXED_BBOX from the GDS; Magic's `lef read` then sets FIXED_BBOX to (0, 0, SIZE) and drops `ORIGIN 40 0`, so the frame abutted (0,0,155,350) while the geometry is at (-40,0,115,350): both pads 40 um off, overlapping fill10 / fill5 (`pad_place_run7_vs_pass1.txt`; abutment check "absorbs 0 + 8"). The LEF is optional for `setup_custom.sh`; the chip GDS comes from the pad GDS |
| 4 | none: `make setup` fails (rc 2, `scripts/setup.sh` does not exist in `fd1c3ba`) | harness; run 7 did not run it either |
| 5 | custom pad checks run from OUTSIDE the tree: `pad_edge_check.py`, `pad_abutment_check_custom.tcl` of `wide-custom-pads-cm` `ba94c12` (copied to `/var/tmp/run8/checks/`), on the package pad GDS resp. `magic/custom_io/` | coordinator's instruction (not added to the run tree) |
| 6 | chip checks with the h-harness scripts (`scripts/harness/check_chip.py`, `check_slot16.py` of `claude/h-harness`) and the new `tools/pad_place.py`, `pin_reach.py`, `wrapper_labels.py` (in `tools/` of the artifacts) | per-pad flattened XOR, placement, connectivity |

Not changed: no harness script, no other project. Projects as `make projects` fetched them (newest commits; versions in
`config.txt.run8`). Slot 8's URL in `config.txt` is `https://github.cm/...` (typo, clone refused); slots 5, 11, 13, 18 have no GDS.
