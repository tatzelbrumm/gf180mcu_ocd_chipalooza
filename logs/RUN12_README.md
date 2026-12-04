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

## drc-final (19 deck groups)

(see the section added when the pieces finish)
