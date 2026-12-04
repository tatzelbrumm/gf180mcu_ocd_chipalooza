# Harness run 12: the delivered slot 16, full harness flow and chip-level LVS (task V, row 9; session h-harness)

**Scratch only.** Nothing is pushed to Tim's repository; the run's artifacts go to the fork as the new branch
`chipalooza_artifacts_run12` (bundle on `sudel_buecher`, pushed by the coordinator).

## Inputs

| What | Value |
| --- | --- |
| Harness | Tim's `RTimothyEdwards/gf180mcu_ocd_chipalooza` `main` @ `76eea2f`, checked out into `/var/tmp/run12`. Since run 11's base `fd1c3ba` only `config.txt` has changed (`git diff --stat fd1c3ba 76eea2f`: 1 file) |
| Slot 16 | `s16_source` `https://github.com/tatzelbrumm/gf180_cm_slot16` (unchanged), `s16_version` `main 914eea3` = the delivered package |
| Delivered files, as checked out by `make projects` (`dependencies/slot_16`) | `final/gds/slot_16.gds` md5 `05e0f3ab…`; input pad `gds.gz` `b9f5a964…`, `.lef` `2d2e0c42…`, `.spice` `2dfb9794…`; output pad `gds.gz` `220df963…`, `.lef` `cf1b5b95…`, `.spice` `7389aa4b…` |
| Pads in `config.txt` | lines 173 / 174: `s16_an[0]` `gf180mcu_IOPadSingle2Diff`, `s16_an[1]` `gf180mcu_IOPadDiff2Single`. Tim's `76eea2f` names PDK `gf180mcu_ocd_io__asig_5p0` pads there (`logs/config_s16.diff`) |
| PDK | the run 7 overlay `/var/tmp/run7/pdk_overlay` (open_pdks `e7a6777`). It adds the SRAM `cdl/` link (run 11 item 6) and `gf180mcu_ocd_alpha_misc/mag` from `RTimothyEdwards/gf180mcu_ocd_alpha` `0597ebd` |

## Changes made by hand (scratch clone only), as in run 11

`RUN12_CHANGES.md` has the details. The fixes carry run 11's md5s:

| Fix | md5 |
| --- | --- |
| locking patch for `extract-top` | `54f36150…` |
| PDK `gf180mcu_ocd_io.spice` as `netlist/schematic/gf180mcu_ocd_io.spice` | `789f10c5…` |
| option A, fork LVS fixes: `lvs_scripts.patch` | `d2ddae25…` |
| option A: `pad_pins.patch`, template part | `9ba0e64b…` |
| option A: `rename_pad_pins.py` | `cd071edb…` |
| option A: SRAM spice path patch | `d4af5ff1…` |

Option A+ is A plus the two delivered pads' spice. `drc-final` runs the harness's own KLayout command with `-rd topcell=gf180mcu_ocd_chipalooza` (run 11 item 9), in 19 deck groups that together select the 177 decks of `all` once (run 11 items 10 and 11). The driver `tools/run12.sh` is restart-safe: each step skips when its status already reads `rc=0`.

## Flow results

| Step | rc | Note |
| --- | --- | --- |
| `projects` | 2 | slot 8's `s8_source` in Tim's `config.txt` line 84 is `https://github.cm/harrydshill/CMOS_INA_GF180MCU` (`.cm`); the clone fails. Not slot 16 |
| `projects-gds` | 2 | slots 5 and 13 have no `slot_<n>.gds`, slot 8 is not cloned. Slot 16: `dependencies/slot_16/final/gds/slot_16.gds`, placed at (375.76, 1755.65) |
| `setup-custom`, `check`, `config`, `padframe`, `wrappers`, `gds-slots`, `gds-prefill`, `gds-final` | 0 | `config` prints "Bad pad type" 6 times for our pads, as in run 11 (observation 6) |
| `extract-top` | 0 | 1265 s |
| `extract-padframe` | 0 | 659 s |

**In the final chip GDS** (`logs/check_chip_final.log`):

- `slot_16` XOR 0 against the delivered `slot_16.gds`, one placement at (375.76, 1755.65);
- both pads XOR 0 against the package, at r270 (26, 2088) and r270 (26, 1918). These are the positions
  `interface_drc.sh` and `region_lvs.sh` assume.

## Top-level LVS: where Tim's flow stops, and what a fix needs

| Try | Result |
| --- | --- |
| `lvs-top` as committed (`logs/lvs-top_as_committed.log`) | netgen stops at `netgen.tcl` line 7, `readnet spice ../netlist/schematic/gf180mcu_ocd_io.spice`: "No file". The file is not in Tim's repository, and no commit has ever had it. `make` still returns rc 0, because the script ends with `exit 0` |
| with that file (the PDK's) | netgen stops at `netgen.tcl` line 52, `flatten class "$circuit1 gf180mcu_SecondaryProtection"`: "No such cell". The cell is an IHP leftover. rc 0 again |
| (a plain PDK) | would stop at the SRAM read from `libs.ref/gf180mcu_ocd_ip_sram/cdl/`, which open_pdks `e7a6777` does not have (run 11 observation 2; the overlay supplies it here) |
| option A (`logs/lvs-top.A.log`) | runs to the end. **Netlists do not match**: layout 720 devices / 1892 nets, reference 663 / 1987, the same as run 11. `housekeeping_top` matches (5020 = 5020 devices, 4872 = 4872 nets); `gf180mcu_ocd_ip__biasgen` 97 = 97 devices, 79 vs 80 nets; `bias_generator_fe` and `power_stage` do not match; the slot wrappers are abstract by design |
| option A+ (`logs/lvs-top.Aplus.log`) | the same counts. The pads' spice adds definitions that no reference instance uses |
| `lvs-padframe` (A) | do not match: 244 / 284 against 187 / 250, the same as run 11. The layout has our two pads; the reference has none |

**Slot 16's two pads and the slot are not compared at chip level, for four reasons.** These are what a fix needs, in Tim's
repository:

1. **`scripts/parse_config.py` (custom pads).** For our pads the generated `verilog/gl/gf180mcu_padframe.v` has:
   - `.PAD(s15_an_1)` on `pad_s16_an_0`: the previous pad's signal, because `signal_name` is assigned only after the
     `.PAD` line;
   - `.PAD(s16_an_0)` on `pad_s16_an_1`;
   - the unexpanded placeholders `PAD_16_0_SIGNALS` and `PAD_16_1_SIGNALS`;
   - the IHP power pin names `.iovdd .iovss .vdd .vss` (lines 1024 to 1045).

   A fix sets `signal_name` before the `.PAD` line, and expands `PAD_<n>_<k>_SIGNALS` for custom pads from the pad's
   verilog (`custom_pads/<lib>/verilog/<pad>.v`): each core pin to a net `s<n>_an_<k>_<pin>`. It also needs the GF
   pin names (`DVDD DVSS VDD VSS`) in the template for custom pads; the fork's `rename_pad_pins.py` leaves custom pads
   alone by design.
2. **The slot wrapper's ports.** The chip extraction (`netlist/layout/gf180mcu_ocd_chipalooza.spice`) gives
   `slot16_wrapper` only the standard pins (`s16_an[0]`, `s16_an[1]`, the supplies, `dig_*`, `analog_bus*`, …). The
   14 core-edge nets of our pads end as pad-local nets (`pad_s16_an_0/outn` …). So the slot–pad connection is invisible
   at chip level, although it exists in the layout (run 11: 13 of 14 pins reach slot metal, and the region LVS below).
   A fix makes the wrapper (or the slot's abstract) carry the custom pins as ports.
3. **The LVS scripts** must read the custom pads' spice (as A+ does), so that the reference has the pad cells.
4. **Slot contents** are abstract (LEF view) in chip LVS by design, so `slot_16` itself is never compared there. Its own
   LVS is l2-slot's, and the region LVS covers slot plus pads.

Also seen, as in run 11:

- the extracted pad subcircuits have no `DVDD` port (`.subckt gf180mcu_IOPadSingle2Diff DVSS VDD VSS pad …`, lines
  1611 and 1730): run 11 traced this to `setup_custom.sh`'s flattened view and the LEF strip labels;
- every pad's supply ports, the PDK pads' included, come out as `VSUBS` at chip level.

## Region LVS instead: slot 16 + both pads as placed, against the schematic top

`docs/migration/h-harness/region_lvs/`: **PASS** on the delivered files, and the negative test (input pad `x` / `y`
swapped) **FAILS** as it should. This is the check the chip flow cannot make (items 1 to 4).

## drc-final (19 deck groups): complete, 4 Dec 19:08 UTC

Every one of the 19 groups ran with rc 0 (`drc/drc_pieces.md`). The longest were `via4` (6850 s, against 3182 s in run 11)
and `rest` (5669 s). Files:

- `drc/gf180mcu_ocd_chipalooza_final.lyrdb.xz`: the merge of the 19 groups (`scripts/harness/lyrdb_merge.py`);
- `drc/drc_summary.txt`: per rule, with every item mapped to chip coordinates through its cell placements
  (`scripts/harness/drc_summary.py`).

**Nothing inside slot 16's box or either custom pad's box.** Boxes, in chip coordinates (µm):

- slot 16: x 375.76..1650.03, y 1755.65..2168.36;
- pad `s16_an[1]`: x 26..376, y 1842.84..1918.16;
- pad `s16_an[0]`: x 26..376, y 2012.84..2088.16.

**Total: 7599 items in 28 rules** (run 11: 7690 in 29 rules). All lie in other slots, the frame or the fill.

### Design rules: 7184 items in 25 rules

| Rule | Items |
| --- | ---: |
| CO.2a | 2186 |
| V1.2a | 1190 |
| PL.2_MV | 1050 |
| V3.2b | 940 |
| MIMTM.1 | 818 |
| DV.8 | 206 |
| PL.9 | 206 |
| V2.2a | 174 |
| V4.2b | 120 |
| V2.1 | 80 |
| NP.5di | 39 |
| M3.2a | 33 |
| ANT.16_i_ANT.2 | 31 |
| ANT.16_i_ANT.4 | 18 |
| CO.11 | 16 |
| metal5_OFFGRID | 14 |
| HRES.1 | 13 |
| PP.5di | 13 |
| DF.18 | 12 |
| V1.3c | 10 |
| V2.4a | 9 |
| NP.5dii | 2 |
| PL.4_LV | 2 |
| MSLOT5.1 | 1 |
| MIMTM.11 | 1 |

### Fill / density rules: 415 items in 3 rules

| Rule | Items |
| --- | ---: |
| DPF.1 | 358 |
| DCF.4 | 41 |
| DPF.4 | 16 |

The density checks (DCF.1a/1b/1d, PL.8, M1.4 to M5.4, MT.3) find nothing. Densities the deck logged
(`drc/pieces/rest.log` in the artifacts):

| Layer | Density |
| --- | ---: |
| COMP | 45.3 % |
| Poly2 | 38.3 % |
| Metal1 | 47.6 % |
| Metal2 | 44.8 % |
| Metal3 | 51.5 % |
| Metal4 | 52.5 % |
| Metal5 / MetalTop | 54.5 % |

### Against run 11

| Rule | Run 12 | Run 11 | Note |
| --- | ---: | ---: | --- |
| M1.2a | 0 | 6 | the slot 16 / input-pad edge, fixed in `05e0f3ab` |
| M3.2a | 33 | 138 | |
| MT.2a | 0 | 3 | |
| MSLOT5.1 | 1 | 0 | new |
| DPF.1 | 358 | 336 | |

Every other rule has the same count. The changes come from other slots' updates in Tim's `76eea2f` config and from
the slot 16 fix. `via4` has more polygons in this chip: 11.4 M against 10.2 M.
