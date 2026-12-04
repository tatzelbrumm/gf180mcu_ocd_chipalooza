# Harness run 11 (session h-harness): slot 16 with two standard 75 um custom pads

- **Base:** Tim's `main` `fd1c3ba` (detached checkout in a scratch clone; none of the fork's commits).
- **Slot 16 package:** `handoff/gf180_cm_slot16` of `tatzelbrumm/gf180_cm_ip__single2diff2single`, branch `claude/h-harness`
  `eddfd8e0` (slot_16 md5 `e6867f65`; pads `gf180mcu_IOPadSingle2Diff` at `s16_an[0]`, `gf180mcu_IOPadDiff2Single` at
  `s16_an[1]`, both 75 x 350 um, no `absorb`). The output pad's spice view was corrected in `3a78851c` (XPS 40u); the
  harness LVS does not read the pads' spice, so the run's results do not depend on it.
- **Config edits** (`config/config_s16.diff`): `s16_source` = local package repository, pad types on lines 169 / 170.
- **Scratch-only workarounds** (`RUN11_CHANGES.md`, items 1 to 11; nothing pushed to the fork or to Tim's repository):
  3 `locking disable` for `extract-top`; 5 PDK `gf180mcu_ocd_io.spice` as `netlist/schematic/gf180mcu_ocd_io.spice`;
  6 SRAM `cdl/` link to the PDK `spice/` view (PDK overlay); 7 LVS option A = the fork's `lvs_scripts.patch`,
  `pad_pins.patch` (template part; generated verilog renamed with the fork's `rename_pad_pins.py`) and the SRAM path of
  `222528f`; 8 option A+ = A + the pads' spice (one `lvs-top` run); 9 `drc-final` by hand with
  `-rd topcell=gf180mcu_ocd_chipalooza`.
- **Results:** `RUN11_RESULTS_LVS.md` (observations on Tim's `fd1c3ba` with file and line; LVS A / A+ / padframe;
  the DVDD-port question). Placement, chip XOR and pin connectivity: `logs/` (pin_reach, pin_net_probe, strip_probe,
  check_chip, pad_place).
- `gds/`: final (filled) and pre-fill chip GDS, top cell `gf180mcu_ocd_chipalooza`. `netlist/`: extracted
  `gf180mcu_ocd_chipalooza.spice` (extract-top) and `gf180mcu_padframe.spice` (extract-padframe). `lvs/`: netgen outputs
  (`comp_gf180mcu_ocd_chipalooza.A.out`, `.Aplus.out`, `comp_gf180mcu_padframe.A.out`). `verilog/`: the padframe verilog
  as `make config` generated it, and after the option A rename.
- **drc-final:** "scratch only, top-cell name corrected, run in 19 deck groups (decks=...), same deck / topcell / deep / thr":
  `RUN11_RESULTS_DRC.md`, `drc/` (merged lyrdb, summary, per-piece reports and logs, deck selection check, tools).
