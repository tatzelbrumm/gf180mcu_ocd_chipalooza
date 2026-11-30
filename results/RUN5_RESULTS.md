# Run 5 results (custom_padframe c66d733; slot 16 from the hand-over repository gf180_cm_slot16 @ 0033b252f692557745f122a4a7292470979a73c6)

Scope (user decision): every step except lvs-top and drc-final. Judged by log and output files, not by exit code. Slot 13 stays empty (its repository cannot be cloned).

## What differs from run 4
- Slot 16 is no longer the design repository plus a hand copy of the art file: `config.txt` `s16_source` / `s16_version` point to `tatzelbrumm/gf180_cm_slot16`, `main`, `0033b252f692`; `make projects` cloned it into `dependencies/slot_16`; `get_project_gds.sh` found `final/gds/slot_16.gds` there (blob a17433f89b6fdc7314229e005e98f4ad4aaf14e6; the only candidate). `user_projects.tcl` places `slot_16/final/gds/slot_16.gds`.
- The art file is the art session's version `bb75795` of `art/aloisius-qsl`: `aloisius_art` without NDMY, with 6936 drawn COMP squares under one Pplus rectangle; `papst_text` with PMNDMY and two NDMY tiles.
- Base `custom_padframe` c66d733 (run 4: 4f8ec1b). Newest commit of every other project; the placed slots are the same 7 as in run 4 (2, 4, 6, 7, 15, 16, 17) and the project commits are those of run 4.

## Fill result (final GDS, slot_16 placed at 375.76, 1755.65 um)
| box | drawn COMP | COMP dummy (22/4) | dummy on poly or metal layers |
|---|---|---|---|
| Aloisius (70.0, 103.2)-(207.2, 309.6) um in slot coordinates | 6936 squares, Pplus 1 | 0 | 0 |
| PAPST text (232.0, 187.7)-(687.25, 225.05) um | 0 | 5 touching, 94.8 um2 inside (in the gap between its two NDMY tiles) | 0 |
Run 4 (art without the grid): 18 and 5 COMP dummy squares.

## Steps
| step | verdict |
|---|---|
| submodules, check, clean-config, config, padframe, wrappers, symbols, gds-slots, user-id | rc 0 |
| projects | rc 2: slot 13 cannot be cloned (as before); the other projects were cloned |
| projects-gds | rc 2: errors only for the slots without GDS (1, 5, 8, 11, 14, 18) and the unpopulated slot 13 |
| gds-prefill, gds-final | rc 0 (276 s, 116 s); top cell `gf180mcu_ocd_chipalooza`; 1347 cells. The prefill log differs from run 4's in one line: the source path of slot_16.gds. Magic reads papst_text, aloisius_art and slot_16 without a message |
| extract-sch-top, extract-sch | rc 0; the same 11 "Unmatched subcircuit schematic pin direction" errors on s16_an_* pins (not analysed) |
| extract-top | rc 0, 1679 s; "Total of 13126 errors", the same as runs 3 and 4. The layout netlist is identical in content to run 4's: `magic/run_extract_chipalooza_top.sh` marks every slot wrapper as abstract (`LEFview`), so the insides of slot_16 (and the new COMP grid) are not extracted by this flow |
| lvs-verilog | rc 2: Subcell(s) failed matching (`slot10_wrapper`, the known slot 10 problem); `validate/lvs/comp.out` has no line differing from run 4's |
| extract-frame | rc 0, "Total of 16 errors" |
| lvs-frame | rc 0 but "Netlists do not match"; `comp_chipalooza_frame.out` byte-identical to run 4's |
| extract-padframe | rc 0, 812 s, "Total of 16 errors" |
| lvs-padframe | rc 0 but "Netlists do not match"; `comp_gf180mcu_padframe.out` byte-identical to run 4's |

## Not tested by this run
How Magic extracts the drawn COMP / Pplus grid and whether netgen matches the pin list of slot_16: the chip-level extraction treats the slot wrapper as an abstract cell. DRC of the final GDS (drc-final was not run).

## Files
`final_gds/`, `prefill_gds/` (xz chunks, unpack with gds_unpack.sh), `mag_files.tar.xz`, `cells.tsv` (of the final GDS), `config.txt.run5`, `user_projects.tcl`, `results/` (this file, RUN5_STEPS.md, the three comparison outputs, the layout netlist of the top level as xz), `fixes/RUN5_CHANGES.md`. Logs: branch `chipalooza_logs`, run folder `run-20261130T0236Z`.

## lvs-top and drc-final (added 2026-11-30, user: "continue with the lvs-top and drc-final steps")
- lvs-top: rc 0, 27 s, "Netlists do not match". comp_gf180mcu_ocd_chipalooza.out has no line differing from run 3's after removing the clone paths (35 mismatch lines in both).
- drc-final: rc 0, 16120 s (4 h 29 min), started 04:04:30 UTC, ended 08:33:10 UTC. gf180mcu_ocd_chipalooza_final.lyrdb.xz: 3289 violations in 17 rules, counted by category.
  ANT.16_i_ANT.4 13, ANT.16_i_ANT.6 5, DCF.4 41, DF.18 12, DPF.1 336, DPF.4 16, DV.8 206, M3.2a 105, M4.2a 4, MT.2a 3, PL.2_MV 1050, PL.9 206, PP.2 4, V2.1 80, V2.2a 148, V3.2b 940, V4.2b 120.
- Compared with run 3 (same counting of its .lyrdb): every rule has the same count; only cell names differ where other slots' newest commits renamed cells (IZ_* -> DK_*, FR_ldo_top -> QR_ldo_top). No violation is in a cell named slot_16 or in the Aloisius art box area (cell-name test only; positions not checked).
- results/drc_final_rule_times.txt: seconds per rule (time to the next "Executing rule" line); longest V4.1 4862 s, GR.2 1583 s, DM1.8 678 s.
