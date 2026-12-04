# Run 11 drc-final: results (session h-harness)

**Label:** scratch only, top-cell name corrected, run in 19 deck groups (decks=...), same deck / topcell / deep / thr.

- **Input:** `gds/gf180mcu_ocd_chipalooza_final.gds.gz` of this branch (the final chip GDS, with fill), top cell
  `gf180mcu_ocd_chipalooza`.
- **Deck:** `gf180mcu.drc` of the PDK overlay `/var/tmp/run7/pdk_overlay/gf180mcuD` (KLayout 0.30.12). The
  options are the command of `validate/run_klayout_drc_final.sh` with `-rd topcell=gf180mcu_ocd_chipalooza` (item 9):
  `run_mode=deep thr=16`. The deck logs `metal_level 5LM`, `metal_top 11K`, `MIM option B`, `workers 1`.
- **Why 19 pieces:** container restarts at about 19:35, 19:54, 00:03 and 01:00 UTC killed three whole-chip runs. A
  whole-chip run writes its lyrdb only at the end. Their logs are in `drc/died/`: the 17:22 run reached DM2.3 (log
  stops at 19:25) before 19:35; the 19:43 run reached V2.3c; the 21:16 run reached GR.2.
- **The pieces:** each piece is the same command plus `-rd decks=<spec>`, one KLayout per piece, two at a time
  (`drc/tools/drc_chunks.sh`, `drc/pieces/CHUNKS.txt`).
  - `drc/deck_select.txt` (from `drc/tools/deck_select_check.rb`) shows that the 19 specs select the 177 decks of
    `all` exactly once: none twice, none missing.
  - The pieces in flight at the 01:00 restart (`via4`, `dummy_metal3`) were run again; their partial logs are kept as
    `*.killed_0100.log`.
  - Each piece's report is `drc/pieces/<piece>.lyrdb`. `drc/gf180mcu_ocd_chipalooza_final.lyrdb` is their merge
    (`drc/tools/lyrdb_merge.py`: union of categories and of cells by name and variant, all items).
- **Memory, checked because of the restarts:** `drc/mem.log`, one line per minute from 01:04. Peak cgroup use is
  6.9 GB of a 13.7 GB limit; `failcnt` 0 and `oom_kill` 0. KLayout logged at most 4.9 GB in the whole-chip runs. No
  sign that memory caused the restarts. The cgroup counters reset at each boot, so the earlier restarts cannot be
  checked.

## Pieces: every one ran to completion (rc 0); none failed

`drc/drc_pieces.md` has the table: piece, spec, rc, seconds, number of rules executed, and KLayout's result line.

| Pieces | Violations |
| --- | --- |
| via1 | 1200 |
| via2 | 263 |
| via3 | 940 |
| via4 | 120 |
| metal1 | 6 |
| metal3 | 138 |
| antenna | 49 |
| rest | 4974 |
| dummy_metal1 to 5, metal2, metal4, mslot | 0 each |
| via5, dummy_metal6, metal5 | 0 each, and they execute no rule at `metal_level 5LM` (see below) |

The deck's own level guards make via5, dummy_metal6 and metal5 execute no rule at 5LM, just as they do in the
whole-chip run:

- via5: `next unless metal_level > 5`;
- dummy_metal6: `next unless metal_level >= 6`;
- metal5: with 5LM the top metal is checked by the `metaltop` deck, which is in `rest`.

The sum of the pieces equals the merged total, 7690.

## Totals

**7690 violation items in 29 rules** (`drc/drc_summary.txt`, `drc/tools/drc_summary.py`).

The deep-mode report gives each item in the coordinates of its cell. The summary maps every item to the chip through
its cell's placements. All 7690 items have a placement; each maps to exactly one chip position.

Boxes, in chip coordinates (µm):

- slot 16: x 375.76..1650.03, y 1755.65..2168.36;
- pad `s16_an[1]` (D2S): x 26..376, y 1842.84..1918.16;
- pad `s16_an[0]` (S2D): x 26..376, y 2012.84..2088.16.

The two pad boxes overlap slot 16's box by 0.24 µm at x 375.76..376.

### Design rules: 7297 items in 26 rules

| rule | items | in slot 16 | in pad S2D | in pad D2S |
| --- | ---: | ---: | ---: | ---: |
| CO.2a | 2186 | 0 | 0 | 0 |
| V1.2a | 1190 | 0 | 0 | 0 |
| PL.2_MV | 1050 | 0 | 0 | 0 |
| V3.2b | 940 | 0 | 0 | 0 |
| MIMTM.1 | 818 | 0 | 0 | 0 |
| DV.8 | 206 | 0 | 0 | 0 |
| PL.9 | 206 | 0 | 0 | 0 |
| V2.2a | 174 | 0 | 0 | 0 |
| M3.2a | 138 | 0 | 0 | 0 |
| V4.2b | 120 | 0 | 0 | 0 |
| V2.1 | 80 | 0 | 0 | 0 |
| NP.5di | 39 | 0 | 0 | 0 |
| ANT.16_i_ANT.2 | 31 | 0 | 0 | 0 |
| ANT.16_i_ANT.4 | 18 | 0 | 0 | 0 |
| CO.11 | 16 | 0 | 0 | 0 |
| metal5_OFFGRID | 14 | 0 | 0 | 0 |
| HRES.1 | 13 | 0 | 0 | 0 |
| PP.5di | 13 | 0 | 0 | 0 |
| DF.18 | 12 | 0 | 0 | 0 |
| V1.3c | 10 | 0 | 0 | 0 |
| V2.4a | 9 | 0 | 0 | 0 |
| **M1.2a** | **6** | **6** | **6** | 0 |
| MT.2a | 3 | 0 | 0 | 0 |
| NP.5dii | 2 | 0 | 0 | 0 |
| PL.4_LV | 2 | 0 | 0 | 0 |
| MIMTM.11 | 1 | 0 | 0 | 0 |

### Fill / density rules: 393 items in 3 rules, none in slot 16 or our pads

| rule | items |
| --- | ---: |
| DPF.1 | 336 |
| DCF.4 | 41 |
| DPF.4 | 16 |

These rules ran and found nothing: DCF.1a/1b/1d, PL.8, M1.4 to M5.4, MT.3, the other DCF / DPF rules, and DM*.2b/3/8
of levels 1 to 5.

Densities logged by the density deck:

| layer | density |
| --- | ---: |
| COMP | 46.9 % |
| Poly2 | 41.7 % |
| Metal1 | 45.4 % |
| Metal2 | 42.7 % |
| Metal3 | 49.6 % |
| Metal4 | 50.1 % |
| Metal5 / MetalTop | 51.9 % |

### Where the items are (cells with the most items)

| cell | items |
| --- | ---: |
| `AH_ring_osc` | 1068 |
| `ES_lpopamp` | 940 |
| `AH_loop_filter` | 723 |
| `ES_lpopamp_slice:m90` | 722 |
| `ES_lpopamp_slice:m0` | 722 |
| `POLY2_FILL` | 336 |
| `AH_ring_osc_rep_bias_p` | 332 |
| `gf180mcu_padframe` | 228 |
| `AH_pfd_cmos` | 208 |
| `AH_gf180mcu_tjd_ip__rofncppll` | 153 |
| `AH_ring_osc_dly_p` | 148 in each of 4 variants |
| `slot_6` | 120 |

Slot 16 has 3 items, the pad rail cell `U3_3LM_METAL_RAIL` has 3, and both groups are the finding below.

## Finding in slot 16: one M1.2a spot at the slot / input-pad edge (6 items, one location)

- **Slot side:** slot 16's Metal1 shape at slot x 0.15..0.55, y 280.85..288.25. In the chip that is x 375.91..376.31,
  y 2036.50..2043.90, at the height of the pin labels `s16_an_0_y` (y 282.355) and `s16_an_0_x` (y 287.355).
- **Pad side:** the input pad's (`gf180mcu_IOPadSingle2Diff`, `s16_an[0]`) Metal1 rail along its core edge, cell
  `U3_3LM_METAL_RAIL` (`3LM_METAL_RAIL` in the package; the harness adds `U3_`). It is pad-local y 348.945..349.785
  and runs the full pad width, x -0.16..75.16. It ends at pad y 349.785, which is chip x 375.785 or slot x 0.025.
  So any slot Metal1 closer than slot x 0.255, along the pad's 75 µm, violates M1.2a.
- **The gap:** 0.125 µm against the 0.23 µm minimum. KLayout reports the same spot three times in each of the two
  cells: the 0.15 and 0.2 µm edges of the slot shape against the rail.
- **Why the earlier checks missed it:** the slot's own DRC does not see the pad, and the pad's does not see the slot.
  It appears only in the assembled chip.
- **Fix, either side:**
  - in the slot, start that Metal1 at slot x ≥ 0.255 (≥ 0.23 µm from x 0.025);
  - in the pad, end the rail at pad y ≤ 349.68 (0.23 µm from the slot shape's edge at
    pad y 349.91), or keep the rail as it is and merge the two shapes deliberately.
    Merging connects the slot shape to the pad's rail net, so that is a circuit decision.
- **Output pad:** nothing at the output pad (`s16_an[1]`).
