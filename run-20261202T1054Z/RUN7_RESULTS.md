# Run 7 results: ABORTED (wide-pad flow abandoned)

**Run aborted 2026-12-02 14:31 UTC** on the owner's decision (relayed by the coordinator): no more changes to the
harness, the wide-pad flow (`absorb=`) is abandoned, the slot 16 pads go back to the standard 75 um geometry.
`drc-final` was killed after 2 h 19 min without a report. Everything below is archived as it was; it is not a
result for the future 75 um flow.

Run of `wide-custom-pads-cm` `ba94c12` with the REAL slot 16 pads and the REAL `slot_16` (fixes/RUN7_CHANGES.md: the
pads changed on migration while the run went; the steps that depend on them were rerun). Run 6 numbers: chipalooza_logs
run-20261201T2351Z. Times are of the last (valid) execution.

| step | run 7 | run 6 (dummy wide pads, art slot) |
|---|---|---|
| config / padframe / wrappers | rc 0; both real pads with absorb=4,4; padframe moved no label | rc 0 |
| custom pad checks | abutment (pad cells only): WIDE 4 + 4, CUSTOM_OK both, custom_bad 0; `pad_edge_check.py --pins --absorb 4,4`: ok both | (not available for wide pads then) |
| projects-gds | 7 projects placed (2, 4, 6, 7, 15, 16, 17); none for 1, 5, 8, 11, 13, 14, 18 (rc 2) | same |
| gds-prefill / gds-final | rc 0, 260 s / 56 s (final .gz replaced by hand, RUN7_CHANGES item 7) | 244 s / 95 s |
| chip GDS vs package (flattened XOR, all layers) | pre-fill and final: `slot_16` XOR 0, placed once at (375.76, 1755.65); `gf180mcu_IOPadSingle2Diff` XOR 0; `gf180mcu_IOPadDiff2Single` XOR 0; no fill in either art box | slot and dummy pads XOR 0 |
| slot_16 vs this run's slot16_wrapper | 63/63 labels identical; slot metal at every label inside the wrapper's pin rectangle (57 fully covered: the output pad's stubs are 0.5 um, the slot's pins 0.38 um inside); art cells XOR 0 against the art slot | 63/63 (art slot) |
| extract-top | rc 0, 1679 s, with `locking disable` (RUN7_CHANGES item 6): 12990 errors (top cell 12958, run 6 12948; every other cell as run 6), 149 warnings (146 of them in the two real pads: 81 / 65) | 12980 errors, 3 warnings |
| lvs-top | "Netlists do not match": 508 = 508 devices, 1730 vs 1829 nets (as run 6); `gf180mcu_IOPadSingle2Diff`, `gf180mcu_IOPadDiff2Single` match at cell level (7 symmetries each); 64 Mismatch lines in comp_gf180mcu_ocd_chipalooza.out | same counts, 28 Mismatch lines |
| extract-padframe / lvs-padframe | 879 s / 14 s; both real pads match at cell level (7 symmetries; inner `_wr4_4` and `_wr4_4_gutted` match, the latter with the merged `*_dss` property errors); top level 189 = 189 devices, 264 vs 265 nets (`vdd3v3` / `vss3v3`, not slot 16) | same top level; dummy pads matched |
| extract-frame, lvs-frame, lvs-verilog | 16 errors; "do not match"; "Subcell(s) failed matching" (slot 10, known) | identical |
| drc-final | ABORTED: started 12:12:20 UTC on the final GDS, killed 14:31:53 UTC at rule CO.3, no report (logs/drc_aborted_wide_pad_flow_abandoned/) | 3289 violations in 17 rules (run 5); run 6 none |

Not compared in detail: the 64 vs 28 Mismatch lines of the chip LVS (the counts at top level are identical).
