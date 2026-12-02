# Run 8 results (Tim's 1 Dec harness, real slot 16, real wide pads; up to gds-final)

Run of `absorb-fill10-example` `cd187f2` (Tim's `main` `fd1c3ba` + absorb in `parse_config.py`), with the real pads
`gf180mcu_IOPadSingle2Diff` (s16_an[0]) and `gf180mcu_IOPadDiff2Single` (s16_an[1]), 155 x 350 um, `absorb=4,4`, and the
real `slot_16` (migration `457c21d`, l2-slot `7a1a93e`), all from a local `gf180_cm_slot16` (fixes/RUN8_CHANGES.md).
Pad views fetched by the harness's own `scripts/setup_custom.sh`. Times of pass 2 (the result); pass 1: `pass1_lef_bbox/`.

**Main finding: the chip GDS of this flow does not connect slot 16 to its pads.** Tim's `gen_padframe.tcl` labels a custom
pad only with `label_pad` (Metal5 over the bond pad, label `s16_an[k]`); it never calls `label_left_signal` for the pad's
core pins. The slot 16 wrapper has 52 labels (run 7: 63): the 13 pins `s16_an_0_{vref,outp,outn,vcm,iref,en_3v3,en_3v3_b}`,
`s16_an_1_{vinp,vinn,vref,iref,en_3v3,en_3v3_b}` are replaced by the single pins `s16_an[0]`, `s16_an[1]`
(`wrapper_labels_*.txt`). In the final GDS each of the 13 pad core pins is open: its Metal2/Via2/Metal3 net has
0 um2 outside the pad; in run 7 all 13 reached slot_16 metal (`pin_reach_run7_vs_run8.txt`).

| step | run 8 (pass 2) | run 7 (wide-custom-pads-cm ba94c12) / run 6 |
|---|---|---|
| submodules | rc 0, 2 s | rc 0 |
| setup | rc 2: `scripts/setup.sh` missing in `fd1c3ba` | not run |
| projects | rc 2, 39 s: slot 8 not cloned (URL `github.cm`, typo in config.txt) | rc 0 / slot 13 not clonable |
| setup-custom | rc 0, 4 s: both pads found in `dependencies/slot_16/pads/<pad>/` (GDS, SPICE; LEF left out, RUN8_CHANGES item 3); `magic/custom_io/<pad>.mag` flattened, FIXED_BBOX (-40,0,115,350) | (did not exist: fork's `custom_pads/gf180_cm_io` views) |
| check, clean-config, config | rc 0 | rc 0 |
| padframe | rc 0, 7 s: pads at run 7's exact positions (left side, y 1972.84-2128.16 and 1802.84-1958.16), no overlap with frame cells; pass 1 (LEF): both 40 um off, overlapping fill10 / fill5 | rc 0 |
| custom pad checks (external) | `pad_edge_check.py --pins --absorb 4,4`: ok both (2 EDGE_WARN each, Metal2 36/0 absent at the wide edges, as in fill10_rails). Abutment check on `magic/custom_io`: `WIDE 4 + 4` both, but CUSTOM_BAD "no port DVDD/DVSS/VDD/VSS/pad": the flattened views of `setup_custom.sh` have ports without class/use (pass 1: `WIDE 0 + 8`, "no port pad") | ok both; CUSTOM_OK both |
| wrappers, symbols, gds-slots, user-id | rc 0. slot16_wrapper: 52 labels, single pins s16_an[0] (0.24,272.695;4.24,317.015) and s16_an[1]; `check_slot16.py` stops at that pin shape (not at a wrapper edge) | 63 labels, 63/63 = slot_16 |
| projects-gds | rc 2, 7 s: 9 placed (1, 2, 4, 6, 7, 14, 15, 16, 17; slot 1 from `Layout/LNA/`); none for 5, 8, 11, 13, 18 | 7 placed (2, 4, 6, 7, 15, 16, 17) |
| gds-prefill / gds-final | rc 0, 260 s / 89 s (fresh clone, no stale .gz) | 260 s / 56 s |
| chip GDS vs package (flattened XOR, all layers) | pre-fill and final: `slot_16` XOR 0, placed once at (375.76, 1755.65); both pads XOR 0; no fill in either art box | same |
| pad core pins -> slot_16 | **all 13 open** | all 13 connected |
| drc-final, lvs-top, extraction, LVS | not run (instruction) | run 7: lvs-top 508 = 508 devices; drc-final aborted |

Differences from run 6/7 besides the above: Tim's 1 Dec frame (top-edge corrections, no substrate divider between slots);
slot_16 is l2-slot `7a1a93e` (run 7: `f9fb151`); slots 1 and 14 newly placed.
