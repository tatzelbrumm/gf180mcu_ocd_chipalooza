# Run 6 results (interim, stage 2: everything except drc-final; replaced at the final stage)

State 2026-12-02 00:35 UTC. Run 5 numbers from chipalooza_logs run-20261130T0236Z and chipalooza_artifacts_run5.

| step | run 6 | run 5 |
|---|---|---|
| projects-gds | 7 projects placed (2, 4, 6, 7, 15, 16, 17); no slot GDS for 1, 5, 8, 11, 13, 14, 18 (rc 2) | same set (rc 2) |
| gds-prefill / gds-final | rc 0, 244 s / 95 s; final 63.1 MB (.gds.gz) | rc 0, 276 s / 116 s; final 62.6 MB |
| extract-top | first attempt aborted by Magic (FD_SETSIZE, open-file limit; RUN6_CHANGES item 4); rerun with `ulimit -n 1024`: rc 0, 1497 s, "Total of 12980 errors"; per cell identical to run 5 except the top cell gf180mcu_ocd_chipalooza 12948 (run 5: 13094) | 1679 s, 13126 errors |
| lvs-top | "Netlists do not match"; 508 = 508 devices; 1730 vs 1829 nets; 28 Mismatch lines in comp_gf180mcu_ocd_chipalooza.out | identical numbers |
| extract-padframe / lvs-padframe | 762 s / 18 s; "Netlists do not match", 189 = 189 devices, 264 vs 265 nets (the vdd3v3 / vss3v3 nets, not slot 16); the wide slot 16 pads match at cell level (h-harness test build: "match with 2 symmetries with property errors", merged *_dss fingers) | 812 s; same top-level numbers; the placeholder pads matched at cell level |
| extract-frame, lvs-frame, lvs-verilog | extract-frame 16 errors; lvs-frame "Netlists do not match"; lvs-verilog "Subcell(s) failed matching" (rc 2, slot 10 wrapper, known) | identical |
| drc-final | running since 23:58:52 UTC | rc 0, 16120 s, 3289 violations in 17 rules |
