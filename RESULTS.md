# Quick harness test build rerun: package with slot_16 of migration ec6bbe15 (l2-slot 775ceee1), 2026-12-03 12:07 UTC

Same setup as `../testbuild_912d235b/` (fork branch `absorb-fill10-example` `cd187f2`, fresh clone `/var/tmp/run10`;
`s16_source` = local `gf180_cm_slot16` `9d7bc08`: package of claude/h-harness `50481173` without the output pad's LEF;
`s16_an[0]` `gf180mcu_IOPadSingle2Diff` 75 um, `s16_an[1]` `gf180mcu_IOPadDiff2Single absorb=4,4`). Nothing pushed to the
fork; no tags.

| Step / check | rc, s | Result |
| --- | --- | --- |
| submodules | 0, 2 | |
| projects | 2, 47 | slot 8 not cloned (URL typo in Tim's config.txt) |
| setup-custom | 0, 4 | both pads found; FIXED_BBOX input 0 0 75 350, output -40 0 115 350 |
| check, clean-config, config | 0 | |
| padframe | 0, 7 | |
| wrappers, symbols, gds-slots, user-id | 0 | |
| projects-gds | 2, 9 | slot_16 found; no GDS for 5, 8, 11, 13 |
| gds-prefill | 0, 277 | |
| `check_slot16.py` (slot in the clone vs `macros/slot_16/layout/slot_16.gds`) | 0 | CHECK_SLOT16 ok (art SKIP) |
| `check_chip.py` (pre-fill) | | slot_16 XOR 0, placed once at (375.76, 1755.65); both pads XOR 0 |
| `pad_place.py` | | input pad y 2012.84..2088.16, output pad y 1802.84..1958.16; no overlap with frame cells |
| `pin_reach.py` | | **all 13 pad core pins reach slot_16 metal** (input 7, output 6) |
| `pin_net_probe.py` (short probe) | | **no two pins' nets share metal**, either pad |
| `strip_probe.py` | | both frame strips: slot Metal3 touching 0, Metal3 within 0.28 um 0, Via2 within 0.28 um 0 |

Not run: gds-final, extraction, LVS, DRC.
