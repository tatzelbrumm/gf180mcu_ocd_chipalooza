# Run 4 results (custom_padframe 4f8ec1b, art slot_16.gds WITHOUT the NDMY channels)

Scope (user decision): every step of run 3's list except lvs-top and drc-final. Judged by log and output files, not by exit code. Slot 13 stays empty (its repository cannot be cloned).

## What differs from run 3
- Base: `custom_padframe` 4f8ec1b (run 3: f279e08 plus 222528f's three hand fixes, now in the branch); the slot 16 layout is the art version (dummy + `aloisius_art` + `papst_text`), copied by hand to `dependencies/slot_16/gds/slot_16.gds` (blob 6b9afe1b89906696aadff7da2eb00b958af15283).
- Newest commit of every project repository (no pinning): only slot 14 differs from run 3 (142b03af6b4e -> ba04b534e2ae); slot 14 has no GDS and is not placed. The same 7 slots are placed (2, 4, 6, 7, 15, 16, 17); `projects-gds` finds no GDS for 1, 5, 8, 11, 14, 18 and slot 13 is not populated (all as in run 3).

## Steps
| step | verdict |
|---|---|
| submodules, check, clean-config, config, padframe, wrappers, symbols, gds-slots, user-id | rc 0 |
| projects | rc 2: slot 13 cannot be cloned (as run 3); the other projects were cloned |
| projects-gds | rc 2: errors only for the slots without GDS (above) |
| gds-prefill, gds-final | rc 0 (280 s, 122 s); top cell of both `gf180mcu_ocd_chipalooza` (not renamed); 1347 cells (cells.tsv) |
| extract-sch-top, extract-sch | rc 0; each prints the same 11 "Unmatched subcircuit schematic pin direction" errors on `s16_an_*` pins as run 3 (not analysed) |
| extract-top | rc 0, 1713 s; "Total of 13126 errors", the same number as run 3 |
| lvs-verilog | rc 2: Subcell(s) failed matching (`slot10_wrapper`, the known slot 10 problem); `validate/lvs/comp.out` identical to run 3's `comp_lvs_verilog.out` apart from the path of the clone |
| extract-frame | rc 0, "Total of 16 errors" (run 3: 16) |
| lvs-frame | rc 0 but "Netlists do not match"; `comp_chipalooza_frame.out` byte-identical to run 3's |
| extract-padframe | rc 0, 829 s, "Total of 16 errors" (run 3: 16) |
| lvs-padframe | rc 0 but "Netlists do not match"; `comp_gf180mcu_padframe.out` byte-identical to run 3's |

## Finding that led to run 5
In this build's final GDS the harness fill placed COMP dummy squares (22/4) inside the art boxes: 18 in the Aloisius box, 5 in the text box (none on the metal and poly dummy layers), in the ~20 um channels that the art's own NDMY (111/5) rectangles leave open. Run 5 uses a `slot_16.gds` with two NDMY rectangles over the channels (custom_padframe c66d733).

## Files
`final_gds/`, `prefill_gds/` (xz chunks, unpack with gds_unpack.sh), `mag_files.tar.xz`, `cells.tsv` (of the final GDS), `config.txt.run4`, `user_projects.tcl`, `results/` (this file, RUN4_STEPS.md, the three comparison outputs, the layout netlist of the top level as xz), `fixes/RUN4_CHANGES.md` (every change made by hand). Logs: branch `chipalooza_logs`, run folder `run-20261129T2240Z`.
