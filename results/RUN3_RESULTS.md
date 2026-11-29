# Run 3 results by log and output files (not by exit code); written 2026-11-29 03:50 UTC, updated when more arrives
Branch custom_padframe at f279e08, fresh clone, 7 projects placed (slots 2, 4, 6, 7, 15, 16, 17). Changes made by hand: RUN3_CHANGES.md.

| step | verdict |
|---|---|
| submodules, check, clean-config, config, padframe, wrappers, symbols, gds-slots, user-id | ran; padframe has the logo (overlay); wrappers log has 18 "couldn't be read" lines, one per slot (inferred: Magic creating the cells) |
| projects | rc 2 twice: slot 8 URL typo (fixed by hand, item 1), slot 13 repository asks for credentials (private or deleted; left empty) |
| projects-gds | rc 2: 7 placed; slots 1, 5, 8, 11, 13, 14, 18 have no usable slot GDS (slot 11 only 1110x1110 and 1450x1515 um layouts) |
| gds-prefill | done, 256 s: pre-fill GDS 51 MB, 1331 cells, 548 "Error while reading cell" redefinition warnings |
| gds-final | done, 105 s: final GDS 62 MB, 1345 cells, top cell `gf180mcu_ocd_chipalooza` (not renamed) |
| extract-sch-top | netlist written; 11 errors "Symbol chipalooza_frame.sym: Unmatched subcircuit schematic pin direction: s16_an_0_* / s16_an_1_*" (analysis: RUN3_CHANGES.md section 4) |
| extract-top | done, 1543 s: netlist written (5.05 MB); "Total of 13126 errors" (run 2: 13170); 3 port-short warnings s14_an[2]/[1], s5_an[2]/[1], s10_an[1]/[0] |
| lvs-top | after the SRAM path fix (item 5): ran to the end, 43 s, 0 pin errors, "Netlists do not match", 28 Mismatch lines (as in runs 1 and 2); the custom pad cell `gf180_cm_io__asig_in` shows many "Flattening unmatched subcell" lines (placeholder cells match after netgen flattens them: gf180_cm_io__asig_in 246=246 devices, 110=110 nets; gf180_cm_io__asig_out 253=253 devices, 115=115 nets; the top-level mismatch 1730 vs 1829 nets is of the same kind as run 2's 1717 vs 1816; not attributed to the pads) |
| extract-sch | netlist written |
| lvs-verilog | FAILED: "Subcell(s) failed matching: slot10_wrapper(0), slot10_wrapper(1)": the known slot 10 problem (handoff/SLOT10_FIXES.md), not changed |
| extract-frame | done, 83 s: "Total of 16 errors" (the branch notes mention 719 for chipalooza_frame: difference not analysed) |
| lvs-frame | "Netlists do not match" |
| extract-padframe | done, 767 s: "Total of 16 errors" |
| lvs-padframe | "Netlists do not match", 104 Mismatch lines in comp_gf180mcu_padframe.out |
| drc-final | done: rc=0, 16879 s (4 h 41 min), 03:02:42 to 07:44:01 UTC (with the TOPCELL change). Log has no error lines. 18 rules with violations, 3296 in total by the log summary (the .lyrdb holds 3289 items: counts differ slightly, not explained); run 2 had 13 rules, 3163 in total. Same rules as run 2 with the same counts, plus five new ones: M3.2a 105 (slot_7, 35 each in slot_7, chipalooza_frame, slot7_wrapper), MT.2a 3 (slot_7), ANT.16_i_ANT.4 13 and ANT.16_i_ANT.6 5 (both in FR_ldo_top), PP.2 4 (cells gf180_cm_io__asig_in, gf180_cm_io__asig_out and their base cells GF_NI_IN_C_BASE:r270, GF_NI_BI_24T_BASE:r270: custom-pad placeholders; why the stock pads are not flagged: not analysed). Largest: PL.2_MV 1050, V3.2b 940, DPF.1 336, PL.9 206, DV.8 206, V2.2a 148, V4.2b 120. Files: results/gf180mcu_ocd_chipalooza_final.lyrdb, drc-final_violations_by_rule.txt, drc-final_rule_times.tsv (V4.1 alone 6077 s) |

Not run: the pre-fill `drc`, `sim`, `synth-hk`, `synth-ctrl` (the last two need LibreLane under nix; digital layouts are committed).
