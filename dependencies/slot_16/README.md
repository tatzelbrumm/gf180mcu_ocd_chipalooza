# gf180_cm_slot16: Chipalooza #3 delivery package for slot 16

Built in `tatzelbrumm/gf180_cm_ip__single2diff2single`, branch `claude/h-harness`, folder `handoff/gf180_cm_slot16/`,
by `scripts/harness/build_handoff.py` (session `h-harness` of the gf180mcuD migration). It has the layout of the
delivery repository `tatzelbrumm/gf180_cm_slot16` and replaces its content there (the owner pushes).

**State (2026-12-04, `migration` @ `c6f787c3`):** slot 16 and two standard 75 x 350 um custom pads.
`final/gds/slot_16.gds` is `macros/slot_16/layout/slot_16.gds` of the design repository, byte for byte (md5 `05e0f3ab`,
git blob `97fbf6a1`). It comes from l2-slot `b9d36ede`, merged into `migration` as `d3be946f` and accepted in `8d6ae8eb`.
That slot fixes the M1.2a found at the slot / input-pad edge by run 11's `drc-final`: it keeps slot Metal1 out of
x < 0.255 um along both pad spans. The previous slot, md5 `e6867f65` (l2-slot, `cefd497e`), is otherwise the same:
re-routed for both split pads, Metal3 / Via2 kept off the frame's analog-pin strips, hierarchy after the sheets; no
`papst_text` / `aloisius_art` art and no Metal4 shield (owner 2026-12-03). Compared with `e6867f65`, the slot changes
only at slot x 0.15..12.45, y 159..321 um (Metal1 to Metal3 and Via1 / Via2), and its 64 labels are identical.
The pad views are made from committed inputs by `scripts/harness/build_pad_views.py` (recipe `handoff/pad_views.json`,
2026-12-04). Against the accepted package (`gf180_cm_slot16` `21c15da`), the `.lef`, `.spice` and `pads.txt` files are
byte-identical. The two `.gds.gz` differ only in the GDS date fields (BGNLIB / BGNSTR), because the views are now
written without timestamps: XOR 0 on every layer, identical label and cell lists. Pads, both the pad part of a split
(amplifier blocks inside the slot), both `absorb=0`:
`gf180mcu_IOPadSingle2Diff` (input, `s16_an[0]`, l2-input-pad `76aaa1ec`), core-edge pins `outn outp vref vbp vcm x y`;
`gf180mcu_IOPadDiff2Single` (output, `s16_an[1]`, option (c), l2-output-pad `16c69ca0`), core-edge pins
`en_hvd vfb vabp a vcn2 b vabn`. The slot labels all 14 on Metal2 at slot x 0.12 um, inside the 0.24 um overlap with the
pads (Tim's pad frame does not strap custom pad pins).

## Rebuild from a clean checkout

```
git clone https://github.com/tatzelbrumm/gf180_cm_ip__single2diff2single && cd gf180_cm_ip__single2diff2single
git checkout <commit of this package>                 # branch claude/h-harness, or migration after the merge
PDK_ROOT=/foss/pdks PDK=gf180mcuD scripts/harness/make_package.sh <workdir>
```

`make_package.sh` (Magic, netgen, KLayout and the gf180mcuD PDK, e.g. in the IIC-OSIC-TOOLS container) runs these steps:

1. **Pad views:** regenerates both pad views from the recipe `handoff/pad_views.json` with `build_pad_views.py`, i.e.
   `make_pad_views.py <pad gds> <cell> <LVS spice> <views folder> ...`. It stops if the result differs from the
   committed views.
2. **Package:** runs `build_handoff.py`, which also runs `check_slot16.py`, then `make_readme_table.py`.
3. **Checks:** runs `view_lvs.sh` on both packaged pads (verdict by `lvs_verdict.py`) and `interface_drc.sh` on the
   slot and pads as placed in harness run 11.

It ends with `MAKE_PACKAGE ok` and the md5 of every package file. The rebuilt package then shows no git difference.
`PROVENANCE.json` gives, for every file:

- its sha256;
- the source's repository, the commit that last changed it, its path and git blob;
- how the file was made;
- for the pad files, the `make_pad_views.py` command and its inputs: the pad GDS and the LVS spice, each with path,
  commit, blob and sha256.

It also gives the full `build_handoff.py` command.

## What the harness reads

- `final/gds/slot_16.gds`: the slot layout, top cell `slot_16`, 1274.27 x 412.71 um (`scripts/get_project_gds.sh`).
- `pads/<pad>/<pad>.gds.gz` (required), `.lef`, `.spice`: the custom pad views where `scripts/setup_custom.sh` looks.
  `pads/pads.txt`: per pad the `config.txt` position, the `absorb` field and the core-side pins.
- **Needed in the harness:** with two standard 75 um pads, nothing beyond the `config.txt` lines below for Tim's
  `main` (`fd1c3ba`, 1 Dec): `scripts/setup_custom.sh` finds the pad views in this package by their names. Seen in the
  harness test builds: `make setup` fails (`scripts/setup.sh` missing in `fd1c3ba`); `make extract-top` needed
  `locking disable` in Magic in run 7 (not in `fd1c3ba`); whether `lvs-top` takes the pads' spice is being checked.

`config.txt` lines for slot 16:

```
s16_source:  https://github.com/tatzelbrumm/gf180_cm_slot16
s16_an[0]:   gf180mcu_IOPadSingle2Diff   s16_an_0
s16_an[1]:   gf180mcu_IOPadDiff2Single   s16_an_1
```

## Files and provenance

`PROVENANCE.json` has the same in full (git blob of each source, the checks below as run at build time). The table is
written by `scripts/harness/make_readme_table.py`.

<!-- PROVENANCE BEGIN -->
| file here | sha256 (of the file here) | made from (repository @ commit, path) | how |
|---|---|---|---|
| `final/gds/slot_16.gds` | `6007f91e81fe640ac208b427c581e007dfd382144381d9e548e84792c5ee98e3` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `912c4d9`, `macros/slot_16/layout/slot_16.gds` | byte copy |
| `pads/gf180mcu_IOPadDiff2Single/gf180mcu_IOPadDiff2Single.gds.gz` | `c6e48c91bafda5207e64e7244d90849c72fe384e621c09902ff19da0256d9b21` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `97e6004`, `macros/gf180mcu_IOPadDiff2Single/harness/gf180_cm_io/gds/gf180mcu_IOPadDiff2Single.gds` | gzip -9, mtime 0, no name; view made by `python3 -I scripts/harness/build_pad_views.py handoff/pad_views.json <rtdir>` from `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `7d37b47`, `macros/gf180mcu_IOPadDiff2Single/layout/klayout/gf180mcu_IOPadDiff2Single.gds.gz` and `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `087b23c`, `macros/gf180mcu_IOPadDiff2Single/verification/split/pad/lvs_src/gf180mcu_IOPadDiff2Single_sch_lvs.spice` |
| `pads/gf180mcu_IOPadDiff2Single/gf180mcu_IOPadDiff2Single.lef` | `fab2c2470c00a730b5a7417a22106bb77f0dc5a4c2a6cca01cf690fe0ea784ed` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `eddfd8e`, `macros/gf180mcu_IOPadDiff2Single/harness/gf180_cm_io/lef/gf180mcu_IOPadDiff2Single.lef` | byte copy; view made by `python3 -I scripts/harness/build_pad_views.py handoff/pad_views.json <rtdir>` from `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `7d37b47`, `macros/gf180mcu_IOPadDiff2Single/layout/klayout/gf180mcu_IOPadDiff2Single.gds.gz` and `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `087b23c`, `macros/gf180mcu_IOPadDiff2Single/verification/split/pad/lvs_src/gf180mcu_IOPadDiff2Single_sch_lvs.spice` |
| `pads/gf180mcu_IOPadDiff2Single/gf180mcu_IOPadDiff2Single.spice` | `e6c019cbc3dfccde45feadf1b63b3e5cb5ab234651e9fd623d3cb6d127c77410` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `3a78851`, `macros/gf180mcu_IOPadDiff2Single/harness/gf180_cm_io/spice/gf180mcu_IOPadDiff2Single.spice` | header comment lines + .subckt gf180mcu_IOPadDiff2Single block; view made by `python3 -I scripts/harness/build_pad_views.py handoff/pad_views.json <rtdir>` from `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `7d37b47`, `macros/gf180mcu_IOPadDiff2Single/layout/klayout/gf180mcu_IOPadDiff2Single.gds.gz` and `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `087b23c`, `macros/gf180mcu_IOPadDiff2Single/verification/split/pad/lvs_src/gf180mcu_IOPadDiff2Single_sch_lvs.spice` |
| `pads/gf180mcu_IOPadSingle2Diff/gf180mcu_IOPadSingle2Diff.gds.gz` | `c243a1170c7ffcb0798e371c197f9a27eb5e56327aeb750a90e70fe3d0bcc0a5` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `4e98f45`, `macros/gf180mcu_IOPadSingle2Diff/harness/gf180_cm_io/gds/gf180mcu_IOPadSingle2Diff.gds` | gzip -9, mtime 0, no name; view made by `python3 -I scripts/harness/build_pad_views.py handoff/pad_views.json <rtdir>` from `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `dc058d3`, `macros/gf180mcu_IOPadSingle2Diff/pad75/layout/gf180mcu_IOPadSingle2Diff.gds` and `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `dc058d3`, `macros/gf180mcu_IOPadSingle2Diff/pad75/netlist/lvs/gf180mcu_IOPadSingle2Diff.spice` |
| `pads/gf180mcu_IOPadSingle2Diff/gf180mcu_IOPadSingle2Diff.lef` | `0455b58816a91e2d582ca23c9670f7fdb85fb09faf6b60b20be07222beeef9d2` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `4e98f45`, `macros/gf180mcu_IOPadSingle2Diff/harness/gf180_cm_io/lef/gf180mcu_IOPadSingle2Diff.lef` | byte copy; view made by `python3 -I scripts/harness/build_pad_views.py handoff/pad_views.json <rtdir>` from `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `dc058d3`, `macros/gf180mcu_IOPadSingle2Diff/pad75/layout/gf180mcu_IOPadSingle2Diff.gds` and `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `dc058d3`, `macros/gf180mcu_IOPadSingle2Diff/pad75/netlist/lvs/gf180mcu_IOPadSingle2Diff.spice` |
| `pads/gf180mcu_IOPadSingle2Diff/gf180mcu_IOPadSingle2Diff.spice` | `f55bbb7dc14e773501cbf8dd093294764d329649b02aeb4c70146d31458d31d6` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `4e98f45`, `macros/gf180mcu_IOPadSingle2Diff/harness/gf180_cm_io/spice/gf180mcu_IOPadSingle2Diff.spice` | header comment lines + .subckt gf180mcu_IOPadSingle2Diff block; view made by `python3 -I scripts/harness/build_pad_views.py handoff/pad_views.json <rtdir>` from `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `dc058d3`, `macros/gf180mcu_IOPadSingle2Diff/pad75/layout/gf180mcu_IOPadSingle2Diff.gds` and `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `dc058d3`, `macros/gf180mcu_IOPadSingle2Diff/pad75/netlist/lvs/gf180mcu_IOPadSingle2Diff.spice` |
| `pads/pads.txt` | `6589b23cd50db773b650ed16640d5e123c4380879d8b689559bec48e3786f930` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `c8ec260`, `macros/gf180mcu_IOPadDiff2Single/harness/gf180_cm_io/verilog/gf180mcu_IOPadDiff2Single.v` | port order of the verilog modules, checked against .spice and .lef |
<!-- PROVENANCE END -->

`LICENSE` is not made here; the delivery repository keeps its own (identical to `LICENSE` of the design repository,
`cmp`, 2026-12-01).

## What is verified for this package (2026-12-04, `make_package.sh`)

| Check | Result |
| --- | --- |
| slot (`check_slot16.py`, run by `build_handoff.py`) | top cell `slot_16`, 1274.27 x 412.71 um; 64 labels = source; XOR 0 against the source slot; art and shield "absent, not checked" |
| pad views | made from committed inputs by `build_pad_views.py`; a second regeneration gives the same bytes; Magic/netgen LVS of each packaged pad against its spice (`scripts/harness/view_lvs.sh`, with the PDK standard-cell netlist; verdict `scripts/harness/lvs_verdict.py`): Circuits match uniquely, both pads (26 and 24 devices). Input pad: no property errors. Output pad: netgen reports `d_sab` / `s_sab` exchanged on 5 salicide-block (`_dss`) transistors, a netgen pairing artifact (it loses the PDK setup's tie of `d_sab` / `s_sab` to drain / source after merging parallel devices that Magic lists with opposite terminal order); the orientation check finds all 20 `_dss` devices with the long salicide block on the drain-side net, as in the reference. **Correction (2026-12-04):** earlier versions of this README said "no property errors" for both pads; `view_lvs.sh` then missed netgen's wording "match ... with property errors" |
| slot / pad interface DRC (`scripts/harness/interface_drc.sh`: slot and both pads as placed in harness run 11, PDK KLayout deck, all deck groups, deep, thr 16) | **0 design-rule items**; 30 fill / density items in 9 rules, which an unfilled cut-out gives by construction. Negative test with the old slot `e6867f65`: M1.2a, 6 items at slot x 0.15, y 280.85..288.25 against the input pad's core-edge Metal1 rail, as in run 11's full-chip `drc-final`. Outputs: `docs/migration/h-harness/interface_drc/` of the design repository |
| pin names | all 7 input-pad pins and 6 output-pad pins have their `s16_an_<k>_<pin>` label in the slot |

Quick harness test build (2026-12-03, with an earlier slot, not `05e0f3ab`; Tim's 1 Dec harness, up to `gds-prefill`; `outputs/testbuild_ec6bbe15/RESULTS.md`
on `sudel_buecher`): pads placed without overlap; slot and pads XOR 0 in the chip; all 13 pad core pins reach slot metal;
no two pins' nets share metal; the frame's analog-pin Metal3 strips touch no slot Metal3 (the short found with the
previous slot, `testbuild_912d235b`, is gone). Extraction, LVS and DRC of the chip not run.

## What was verified with the earlier wide-pad package (harness run 7, 2026-12-02; logs on the fork's `chipalooza_logs`, folder `run-20261202T1054Z`)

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

- **Power sequencing, a hard limit** (owner 2026-12-03: no keepers on the slot's 5 V level shifters): switch on with
  `enable` = 0, slot `vdd_3v3` before `vdd_5v0`; switch off with `enable` = 0 first, then `vdd_5v0` before `vdd_3v3`.
  `vdd_3v3` off with `vdd_5v0` on can draw up to 4.1 mA (-40 C), and the slot may come up on
  (decided text: g2-slot `2ef727b4`, `docs/migration/g2-slot/SUMMARY.md` section 8 and `INTERFACE.md` section 3).
- Pad ring `DVDD`/`DVSS`: 3.0 to 5.5 V (nominal 5.0 V, may be run at 3.3 V). Pad `VDD`/`VSS`: 3.3 V. Slot: `vdd_5v0`
  (the ring behind the slot's power gate) for all analog, `vdd_3v3` for logic; digital levels 3.3 V.
- Pad pins `s16_an[0]`, `s16_an[1]`: keep them within the ring (DVSS - 0.3 V to DVDD + 0.3 V). Driven 0.5 V outside,
  the output pad draws 0.10 mA (below DVSS) and 4.8 uA (above a 5.5 V ring); 1.0 V outside, 114 mA / 163 mA (typical,
  27 C, devices of the gutted pad only). With the ring unpowered, a driven pad back-powers `DVDD` through the
  output PMOS drain diodes.
- Slot 16 pins: `en_3v3` / `en_3v3_b` 3.3 V logic; the analog bias nets carry gate voltages and 5 uA currents and
  must not be driven from outside except through `analog_bus2/3` in the external-bias mode.
