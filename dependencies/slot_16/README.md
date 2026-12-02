# gf180_cm_slot16: Chipalooza #3 delivery package for slot 16

Built in `tatzelbrumm/gf180_cm_ip__single2diff2single`, branch `claude/h-harness`, folder `handoff/gf180_cm_slot16/`,
by `scripts/harness/build_handoff.py` (session `h-harness` of the gf180mcuD migration). It has the layout of the
delivery repository `tatzelbrumm/gf180_cm_slot16` and replaces its content there (the owner pushes).

**State (2026-12-02, harness run 8; frozen wide-pad version):** the real slot 16: `final/gds/slot_16.gds` is `macros/slot_16/layout/klayout/slot_16.gds`
of the design repository (`migration` @ `457c21d`, the slot of `l2-slot` `7a1a93e` with the control row laid out from the schematic: references, distribution, replica bias, control row under the
`papst_text` art, Metal4 shield, pad nets), byte for byte; the two real custom pads `gf180mcu_IOPadSingle2Diff` (input, at
`s16_an[0]`) and `gf180mcu_IOPadDiff2Single` (output, at `s16_an[1]`), each 155 x 350 um, absorbing 4 + 4 `fill10` stripes
of the pad frame with their own rails (`absorb=4,4`), bond pad where the 75 um pad had it.

## What the harness reads

- `final/gds/slot_16.gds`: the slot layout, top cell `slot_16`, 1274.27 x 412.71 um (`scripts/get_project_gds.sh`).
- `pads/<pad>/<pad>.gds.gz` (required), `.lef`, `.spice`: the custom pad views where `scripts/setup_custom.sh` looks.
  `pads/pads.txt`: per pad the `config.txt` position, the `absorb` field and the core-side pins.
- **Needed in the harness, not in this package (the owner pushes):** the wide-pad support of the fork branch
  `wide-custom-pads-cm` (tested at `ba94c12`); its `custom_pads/gf180_cm_io/` with the views of both real pads
  (`macros/gf180mcu_IOPad*/harness/gf180_cm_io/` of the design repository: gds, mag, lef, verilog copied, the spice
  APPENDED to `spice/gf180_cm_io.spice`, the one file the harness LVS reads); the `config.txt` lines below; and, for
  `make extract-top`, `locking disable` in the Magic extraction scripts (fork branch `magic-extract-locking`).

`config.txt` lines for slot 16:

```
s16_source:  https://github.com/tatzelbrumm/gf180_cm_slot16
s16_an[0]:   gf180mcu_IOPadSingle2Diff   s16_an_0   absorb=4,4
s16_an[1]:   gf180mcu_IOPadDiff2Single   s16_an_1   absorb=4,4
```

## Files and provenance

`PROVENANCE.json` has the same in full (git blob of each source, the checks below as run at build time). The table is
written by `scripts/harness/make_readme_table.py`.

<!-- PROVENANCE BEGIN -->
| file here | sha256 (of the file here) | made from (repository @ commit, path) | how |
|---|---|---|---|
| `final/gds/slot_16.gds` | `52d88cd71877f2e896f4cb07c965029c00c42000e52dec55f51a9713c743bf73` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `f78d2ac`, `macros/slot_16/layout/klayout/slot_16.gds` | byte copy |
| `pads/gf180mcu_IOPadDiff2Single/gf180mcu_IOPadDiff2Single.gds.gz` | `c02840bd459d0ee71fd9d6256e1aaaec2202e3a4b6b27a4fbf42f515a3d15193` | `(no git)` @ ``, `/var/tmp/claude-0/-home-user-gf180-cm-ip--single2diff2single/9375162e-822e-5066-9d01-e88999f3cd03/scratchpad/views_both/gds/gf180mcu_IOPadDiff2Single.gds` | gzip -9, mtime 0, no name |
| `pads/gf180mcu_IOPadDiff2Single/gf180mcu_IOPadDiff2Single.lef` | `d180cc8081b7fe7a7e9099eb55ed8dd3dcc809f1a88936c190afd4e43404b1d2` | `(no git)` @ ``, `/var/tmp/claude-0/-home-user-gf180-cm-ip--single2diff2single/9375162e-822e-5066-9d01-e88999f3cd03/scratchpad/views_both/lef/gf180mcu_IOPadDiff2Single.lef` | byte copy |
| `pads/gf180mcu_IOPadDiff2Single/gf180mcu_IOPadDiff2Single.spice` | `b603c6b30266183e059d386aa63238b9a884b5dbc78e00e94cf5051904fcbaac` | `(no git)` @ ``, `/var/tmp/claude-0/-home-user-gf180-cm-ip--single2diff2single/9375162e-822e-5066-9d01-e88999f3cd03/scratchpad/views_both/spice/gf180_cm_io.spice` | header comment lines + .subckt gf180mcu_IOPadDiff2Single block |
| `pads/gf180mcu_IOPadSingle2Diff/gf180mcu_IOPadSingle2Diff.gds.gz` | `264b7437c66ec4794f4d236c79b179edd9722ede118d159d8b965f660d0cb736` | `(no git)` @ ``, `/var/tmp/claude-0/-home-user-gf180-cm-ip--single2diff2single/9375162e-822e-5066-9d01-e88999f3cd03/scratchpad/views_both/gds/gf180mcu_IOPadSingle2Diff.gds` | gzip -9, mtime 0, no name |
| `pads/gf180mcu_IOPadSingle2Diff/gf180mcu_IOPadSingle2Diff.lef` | `43cbdd845d2df39cdcf8ec67ca39734b30c5a355b23f2fced2db4ecf1456f731` | `(no git)` @ ``, `/var/tmp/claude-0/-home-user-gf180-cm-ip--single2diff2single/9375162e-822e-5066-9d01-e88999f3cd03/scratchpad/views_both/lef/gf180mcu_IOPadSingle2Diff.lef` | byte copy |
| `pads/gf180mcu_IOPadSingle2Diff/gf180mcu_IOPadSingle2Diff.spice` | `18ec1eab0def34c7cb58503ae13d52dfe4bf457319928125ab09b1b36c6171fa` | `(no git)` @ ``, `/var/tmp/claude-0/-home-user-gf180-cm-ip--single2diff2single/9375162e-822e-5066-9d01-e88999f3cd03/scratchpad/views_both/spice/gf180_cm_io.spice` | header comment lines + .subckt gf180mcu_IOPadSingle2Diff block |
| `pads/pads.txt` | `ad7936f0eed8dc99d59e36f8bb49477242c1274b2150267379b187256968ad05` | `(no git)` @ ``, `/var/tmp/claude-0/-home-user-gf180-cm-ip--single2diff2single/9375162e-822e-5066-9d01-e88999f3cd03/scratchpad/views_both/verilog/gf180mcu_IOPadDiff2Single.v` | port order of the verilog modules, checked against .spice and .lef |
<!-- PROVENANCE END -->

`LICENSE` is not made here; the delivery repository keeps its own (identical to `LICENSE` of the design repository,
`cmp`, 2026-12-01).

## What is verified (harness run 7, 2026-12-02; logs on the fork's `chipalooza_logs`, folder `run-20261202T1054Z`)

| Check | Result |
| --- | --- |
| slot against the wrapper the harness makes with these pads (`check_slot16.py`) | 63/63 labels identical; slot metal at every label inside the wrapper's pin rectangle; art cells XOR 0 against the delivered art slot |
| pads: pin sets | `.spice` = verilog = LEF, both pads; LEF width 155 um = 75 + 20 x 4 |
| fork's custom pad checks (`wide-custom-pads-cm`) | abutment WIDE 4 + 4, CUSTOM_OK, both; edge check `--pins --absorb 4,4` ok, both |
| harness flow config to gds-final with this package as `s16_source` | slot_16 placed once at (375.76, 1755.65) um; in the pre-fill and final chip GDS the slot and both pads are flattened XOR 0 against these files on all layers; no fill in the art boxes |
| pad-frame LVS and chip LVS (`lvs-padframe`, `lvs-top`) | both pads match at cell level (7 symmetries each); top level as in the earlier runs with dummy pads (not slot 16) |
| pad views | Magic round trip identical; Magic/netgen LVS of each pad view against its spice: Circuits match uniquely |
| full-chip DRC (`drc-final`, KLayout, with fill) | see the run 7 results (`results/RUN7_RESULTS.md` on `chipalooza_artifacts_run7`) |

## What is not verified

- Slot 16 against its schematic inside the chip LVS (the harness treats the slot wrapper as abstract); the slot's own LVS
  and DRC are those of the session `l2-slot`.
- `make setup-custom` as a whole (it exits 1 for every `config.txt`, counting the PDK pad `gf180mcu_ocd_io__asig_5p0`).

## Operating limits for the harness owner

See `docs/OPERATING_LIMITS.md` of the design repository (same branch); the summary:

- Pad ring `DVDD`/`DVSS`: 3.0 to 5.5 V (nominal 5.0 V, may be run at 3.3 V). Pad `VDD`/`VSS`: 3.3 V. Slot: `vdd_5v0`
  (the ring behind the slot's power gate) for all analog, `vdd_3v3` for logic; digital levels 3.3 V.
- Pad pins `s16_an[0]`, `s16_an[1]`: keep them within the ring (DVSS - 0.3 V to DVDD + 0.3 V). Driven 0.5 V outside,
  the output pad draws 0.10 mA (below DVSS) and 4.8 uA (above a 5.5 V ring); 1.0 V outside, 114 mA / 163 mA (typical,
  27 C, devices of the gutted pad only). With the ring unpowered, a driven pad back-powers `DVDD` through the
  output PMOS drain diodes.
- Slot 16 pins: `en_3v3` / `en_3v3_b` 3.3 V logic; the analog bias nets carry gate voltages and 5 uA currents and
  must not be driven from outside except through `analog_bus2/3` in the external-bias mode.
