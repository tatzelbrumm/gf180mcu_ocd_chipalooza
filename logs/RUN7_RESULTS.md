# Run 7 results (interim; replaced at the final stage)

Finished and read so far (2026-12-02, 10:50 UTC):

| step | run 7 | run 6 |
|---|---|---|
| config / padframe / wrappers | rc 0; both real pads accepted with absorb=4,4; padframe moved no label | rc 0 (dummy `_w4_4` pads) |
| custom pad checks | `pad_abutment_check_custom.tcl` (pad cells only): WIDE 4 + 4, CUSTOM_OK both, custom_bad 0; `pad_edge_check.py --pins --absorb 4,4`: ok both | (tools without wide support at run 6) |
| projects-gds | 7 projects placed (2, 4, 6, 7, 15, 16, 17); none for 1, 5, 8, 11, 13, 14, 18 (rc 2) | same set |
| gds-prefill / gds-final | rc 0, 280 s / 138 s | 244 s / 95 s |
| chip GDS vs package | final: `slot_16` XOR 0, placed once at (375.76, 1755.65); `gf180mcu_IOPadSingle2Diff` XOR 0; `gf180mcu_IOPadDiff2Single` geometry XOR 0 (4 labels of the PDK cell `comp018green_esd_cdm` that the pad's own copy lacks); no fill in either art box | |
| extract-top, lvs-top, extract-padframe, lvs-padframe, frame steps, drc-final | running | |
