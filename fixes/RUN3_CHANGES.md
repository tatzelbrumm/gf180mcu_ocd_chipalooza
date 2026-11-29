# Run 3 (minesweeping of custom_padframe, f279e08): every change I made, and why
Written by the harness build session, 2026-11-29. Status: draft while the run is going; the list is complete for everything done up to the extraction.
Base: fresh clone of branch `custom_padframe` of tatzelbrumm/gf180mcu_ocd_chipalooza at f279e08, in /home/user/run3/gf180mcu_ocd_chipalooza.

## 1. Short answer for the custom pads
None of the changes below was needed because of the custom pads. Each one is either a pre-existing problem of the harness (it also occurs without custom pads) or of the cloud environment.
Observation, not yet analysed: `make extract-sch-top` reports 11 errors that name slot 16's pad pins (section 4).

## 2. Changes I made by hand (what a reader has to know)
| # | Change | Why (symptom, log) | Custom pads? |
|---|---|---|---|
| 1 | `config.txt`, line 87: `s8_source` `https://github.cm/harrydshill/...` -> `https://github.com/harrydshill/...` (PATCH_config_slot8_url.patch) | `make projects` failed for slot 8: "unable to access 'https://github.cm/...': CONNECT tunnel failed, response 403" (projects.log lines 22-23) | no: typo in the harness config |
| 2 | `validate/run_klayout_drc_final.sh`: the DRC is asked for the cell `${TOPCELL}` (default `gf180mcu_ocd_chipalooza`) instead of `${PROJECT}` (PATCH_validate_run_klayout_drc_final.sh.patch; reason and the lost check: NOTE_FOR_TIM_top_cell_name.md) | the final GDS keeps the top cell `gf180mcu_ocd_chipalooza`; the unchanged script asks for `gf180mcu_ocd_chipalooza_final` and stops with "Cell name ... not found in input layout" (seen in an earlier run; not run unpatched in run 3) | no |
| 3 | File copy `dummies/slot_16/gds/slot_16.gds` -> `dependencies/slot_16/gds/slot_16.gds` (untracked file inside the submodule dir) | as in handoff/MINESWEEPING_NOTES.md item 3: the project repository of slot 16 has no slot_16.gds | yes, by design of the branch (a placeholder layout) |
| 4 | PDK overlay /home/user/run3/pdk_overlay: symlinks to /foss/pdks/gf180mcuD plus `libs.ref/gf180mcu_ocd_alpha_misc/mag` -> `misc/magic` of RTimothyEdwards/gf180mcu_ocd_alpha at 0597ebd; `PDK_ROOT` points to it for every step (set in /var/tmp/env.sh) | as in handoff/MINESWEEPING_NOTES.md item 2: the cloud PDK has no gf180mcu_ocd_alpha_misc; without it `make padframe` loses the logo. With the overlay the padframe log has no "couldn't be read" for open_source | no: environment |
| 5 | `validate/run_lvs_ocd_chipalooza.sh` line 52: the SRAM netlist path `.../gf180mcu_ocd_ip_sram/cdl/...sram1024x8m8wm1.cdl` -> `.../spice/...sram1024x8m8wm1.spice` (PATCH_validate_run_lvs_sram_spice.patch) | `make lvs-top` stopped after 3 s: "Error in SPICE file read: No file .../cdl/gf180mcu_ocd_ip_sram__sram1024x8m8wm1.cdl" (lvs-top.log); the PDK has only the .spice | no |

Not changed: any custom pad file, `scripts/parse_config.py`, the padframe templates, the Makefile, the LVS scripts, `config.txt` apart from item 1 and the lines written by `make projects`.

## 3. Changes the make steps wrote (not edits)
- `make projects` (project clone script): wrote the `s<N>_version` commit hashes into `config.txt` (12 lines) and added 39 lines to `.gitmodules`; staged `dependencies/slot_*` (13 project clones: slots 1, 2, 4, 5, 6, 7, 8, 11, 14, 15, 16, 17, 18). Slot 13 (`https://github.com/GTIceLab/GF180_Chipalooza`) could not be cloned: git asks for a username (private or deleted); left empty.
- `make clean-config`, `config`, `padframe`, `wrappers`, `symbols`, `user-id`, `gds-slots`, `extract-sch-top`: rewrote tracked files in the clone (magic/slot*_wrapper.mag, symbols, `_lvs.v`, `netlist/schematic/gf180mcu_ocd_chipalooza.spice`) and moved the previous generated files to `archive/`. 82 tracked files differ from f279e08 in total (git diff --stat), almost all of this kind. Their content comes from the steps; I did not edit them.
- `make projects-gds`: 7 projects placed (slots 2, 4, 6, 7, 15, 16, 17); slots 1, 5, 8, 11, 13, 14, 18 have no usable slot GDS (slot 11 has only 1110x1110 and 1450x1515 um layouts, larger than the 1274x413 um slot); `scripts/user_projects.tcl` written.

## 4. Observation about slot 16's pins (not analysed)
`make extract-sch-top` (rc 0, netlist written) printed 11 lines `Error: Symbol chipalooza_frame.sym: Unmatched subcircuit schematic pin direction: s16_an_0_outp`, `s16_an_0_outn`, `s16_an_0_vcm`, `s16_an_0_vref`, `s16_an_0_en_3v3`, `s16_an_0_en_3v3_b`, and `s16_an_1_vinp`, `_vinn`, `_vref`, `_en_3v3`, `_en_3v3_b` (extract-sch-top.log). Analysis 2026-11-29 (read-only, from the logs and custom_pads/): only slot 16 has these errors. The placeholders are copies of `in_c` (`gf180_cm_io__asig_in`) and `bi_24t` (`gf180_cm_io__asig_out`) with the pin names of the IHP pads (custom_pads/README.md). In xschem/chipalooza_frame.sch the s16_an pins are `iopin` (inout); the symbol chipalooza_frame.sym has them as `in` or `out`. I did not trace which script sets the symbol directions, and I did not check whether main has the same errors.

## 5. How to see the exact edits
`git diff` in the clone for the tracked files; the two patches next to this file are the hand edits only.

## 6. Push to the branch custom_padframe (2026-11-29, user permission)
Commit `222528f` on top of `f279e08` in `tatzelbrumm/gf180mcu_ocd_chipalooza`, branch `custom_padframe`, normal push, no force. It contains exactly the hand edits of items 1, 2 and 5 (`config.txt` line 87, `validate/run_klayout_drc_final.sh`, `validate/run_lvs_ocd_chipalooza.sh`) and nothing else. Item 3 (copy of `dummies/slot_16/gds/slot_16.gds` to `dependencies/slot_16/gds/`) and the build output are not in it. Built in a separate worktree from `f279e08`.

## 7. Branch with the scratch clone's files (2026-11-29, user request)
`custom_padframe_run3_tree` (off `custom_padframe` `222528f`): part 1 = all files of `dependencies/slot_15/` and `dependencies/slot_16/` (without `.git` entries, which are archived in `dependencies_git/` together with the git data they point to), plus all other files whose path contains slot15, slot_15, slot16 or slot_16. The rest of the scratch clone is to follow.
