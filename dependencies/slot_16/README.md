# gf180_cm_slot16: Chipalooza #3 delivery package for slot 16 (PRELIMINARY: no slot circuit yet)

Built in `tatzelbrumm/gf180_cm_ip__single2diff2single`, branch `claude/h-harness`, folder `handoff/gf180_cm_slot16/`,
by `scripts/harness/build_handoff.py` (session `h-harness` of the gf180mcuD migration). It has the layout of the
delivery repository `tatzelbrumm/gf180_cm_slot16` and replaces its content when the owner copies it there. Nothing
here has been pushed to that repository or to the harness.

**State (2026-12-01, 23 UTC):** the two custom pads are the **wide** gutted GF180 pads `gf180_cm_io__asig_in_w4_4` /
`gf180_cm_io__asig_out_w4_4`: 155 x 350 um, each widened symmetrically by 4 `fill10` stripes per side into the filler
runs beside it (`absorb=4`), bond pad centred where the 75 um pad had it (common rules, "Wide pads"). They hold the
protection, the output devices, the replica legs (output pad) and the rail straps; the core-side pins do not connect
to anything inside the pads yet and the output gates are open: the amplifiers are laid out by `l2-input-pad` /
`l2-output-pad`. The slot layout is the art slot (63 pins, two art cells) without a circuit (`l2-slot`). Not for
tapeout as it is. **Fallback** (if the harness maintainer does not accept wide pads): the 75 um gutted pads,
package `handoff/variants/fallback_75um/gf180_cm_slot16/` (same slot, `config.txt` without `absorb`).

## What the harness reads

- `final/gds/slot_16.gds`: the slot layout, top cell `slot_16`, 1274.27 x 412.71 um. `scripts/get_project_gds.sh`
  looks in `final/gds/`, then `gds/`, then anywhere; more than one `slot_16.gds` / `.gds.gz` is an error.
- `pads/<pad>/<pad>.gds.gz` (required), `.lef`, `.spice`: the custom pad views, where `scripts/setup_custom.sh` looks
  for them (`final/<view>/`, `<view>/`, `pads/<pad name>/`). `pads/pads.txt`: per pad, the `config.txt` position, its
  `absorb` field and its core-side pins in order (no harness script reads this file).
- **Needed in the harness, not in this package (the owner pushes):**
  1. the wide-pad support: branch `wide-custom-pads-cm` of `tatzelbrumm/gf180mcu_ocd_chipalooza` (`absorb=<n>` in
     `config.txt`, checks and the rails-only `fill10`), tested here at `dc0a6f0`;
  2. its folder `custom_pads/gf180_cm_io/` (`gds/ mag/ lef/ spice/ verilog/`) replaced by
     `macros/gf180_cm_io/harness/gf180_cm_io/` of the design repository (`migration` @ `017469b` or later): it holds
     the wide and the 75 um cells; `scripts/parse_config.py` takes the pin lists from its `verilog/`, `make padframe`
     places the pads from its `mag/` (rectangle pin labels; with point labels the 13 slot 16 pins vanish, `aeab8ef`);
  3. the two `config.txt` lines below (that branch has the placeholders `_w3`, `absorb=3`).

`config.txt` lines for slot 16:

```
s16_source:  https://github.com/tatzelbrumm/gf180_cm_slot16
s16_an[0]:   gf180_cm_io__asig_in_w4_4   s16_an_0   absorb=4
s16_an[1]:   gf180_cm_io__asig_out_w4_4  s16_an_1   absorb=4
```

## Files and provenance

`PROVENANCE.json` has the same in full (git blob of each source, the checks below as run at build time). The table is
written by `scripts/harness/make_readme_table.py`.

<!-- PROVENANCE BEGIN -->
| file here | sha256 (of the file here) | made from (repository @ commit, path) | how |
|---|---|---|---|
| `final/gds/slot_16.gds` | `fd2faa82e1756649dea371d83730ab52364ce8569015558f4a7af319d3bbc334` | `tatzelbrumm/gf180_cm_slot16` @ `0033b25`, `final/gds/slot_16.gds` | byte copy |
| `pads/gf180_cm_io__asig_in_w4_4/gf180_cm_io__asig_in_w4_4.gds.gz` | `8a9ed0b1fd9937fee3270c2a7e1a3fb86705c1aa086a254cd3f312b5fc5b00ba` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `0f02b54`, `macros/gf180_cm_io/harness/gf180_cm_io/gds/gf180_cm_io__asig_in_w4_4.gds` | gzip -9, mtime 0, no name |
| `pads/gf180_cm_io__asig_in_w4_4/gf180_cm_io__asig_in_w4_4.lef` | `937c4992d309f664484744c432bbc2291ecbf254c27e953cbea6afeb93d808cb` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `0f02b54`, `macros/gf180_cm_io/harness/gf180_cm_io/lef/gf180_cm_io__asig_in_w4_4.lef` | byte copy |
| `pads/gf180_cm_io__asig_in_w4_4/gf180_cm_io__asig_in_w4_4.spice` | `5b8fd29bcc0e0b37fe91e4a155a21b37d2c066f6e91f5847407e25dadb5be598` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `0f02b54`, `macros/gf180_cm_io/harness/gf180_cm_io/spice/gf180_cm_io.spice` | header comment lines + .subckt gf180_cm_io__asig_in_w4_4 block |
| `pads/gf180_cm_io__asig_out_w4_4/gf180_cm_io__asig_out_w4_4.gds.gz` | `0ca96fb423e7d679443cb82b2d80ec3ca67d83ca8b7a9639bcee553d271797b9` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `0f02b54`, `macros/gf180_cm_io/harness/gf180_cm_io/gds/gf180_cm_io__asig_out_w4_4.gds` | gzip -9, mtime 0, no name |
| `pads/gf180_cm_io__asig_out_w4_4/gf180_cm_io__asig_out_w4_4.lef` | `cb610e88484683b37c8f5c7d9a73d3385a20712e18ee1fdc5e23777919cbb522` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `0f02b54`, `macros/gf180_cm_io/harness/gf180_cm_io/lef/gf180_cm_io__asig_out_w4_4.lef` | byte copy |
| `pads/gf180_cm_io__asig_out_w4_4/gf180_cm_io__asig_out_w4_4.spice` | `e7a1e1b3c70569fa1d60fd05206f57033f5033a5a1254151352aab1488172496` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `0f02b54`, `macros/gf180_cm_io/harness/gf180_cm_io/spice/gf180_cm_io.spice` | header comment lines + .subckt gf180_cm_io__asig_out_w4_4 block |
| `pads/pads.txt` | `10698ee1b84e51c63432e40e3f87a3630f11d247bdf709457725b7a5eee0b413` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `0f02b54`, `macros/gf180_cm_io/harness/gf180_cm_io/verilog/gf180_cm_io.v` | port order of the verilog modules, checked against .spice and .lef |
<!-- PROVENANCE END -->

`LICENSE` is not made here; the delivery repository keeps its own (identical to `LICENSE` of the design repository,
`cmp`, 2026-12-01).

## What is verified (2026-12-01; command and output named in `docs/migration/h-harness/SUMMARY.md`)

Harness runs in scratch clones of the fork, slot 16 only, this package as `s16_source` (a local git copy).

| Check | Result |
| --- | --- |
| `check_slot16.py` on `final/gds/slot_16.gds` against the art slot of `tatzelbrumm/gf180_cm_slot16` @ `0033b25` | top cell `slot_16`, outline 1274.27 x 412.71 um, 63 labels identical, both art cells unchanged (XOR 0, same position), whole file XOR 0 against the source |
| `check_slot16.py` negative tests (synthetic blocks) | Metal5 under `papst_text`, circuit Metal4 under `papst_text`, a shape in the `aloisius_art` box, a block outside the outline: each FAIL; Metal4 of role `shield` under `papst_text`: PASS; circuit Metal3 under the art and circuit Metal4 outside it: WARN |
| pads: pin order and width | `.spice` port order = verilog module = LEF pins along the core edge; LEF width 155 um = 75 + 20 x 4, both pads |
| `make config padframe wrappers symbols gds-slots`, fork `wide-custom-pads-cm` @ `dc0a6f0`, `absorb=4` | `config` accepts the width; no label moved; `slot16_wrapper` has 63 labels identical (name, layer, position) to `final/gds/slot_16.gds`: widening moves no slot pin |
| fork's checks with the wide support | `pad_abutment_check_custom.tcl`: `WIDE ... absorbs 4 fill10 per side`, `CUSTOM_OK`, both; `pad_edge_check.py --pins --absorb 4`: `EDGE_SUMMARY ok`, both; `custom_bad 3` = the three sub-cell views (base cells, replica block), which the script takes for pads |
| `make projects SLOTS=16`, `setup-custom`, `projects-gds SLOTS=16`, `gds-prefill`, `gds-final` | `setup-custom` finds GDS, LEF, SPICE of both wide pads under `pads/<pad>/` (only error: the known `asig_5p0` one); `slot_16` placed once at (375.76, 1755.65) um; in the pre-fill and the final chip GDS `slot_16` and both wide pad cells are identical to the files here (flat XOR 0); no fill in the `aloisius_art` box; 5 COMP dummies in the `papst_text` box, all in the gap between its NDMY tiles |
| pad-frame extraction and LVS (`make extract-padframe lvs-padframe`) | **both wide pads match at cell level**: "Netlists match with 2 symmetries with property errors", 10 = 10 / 11 = 11 nets; the property errors are those of netgen merging the pads' `*_dss` fingers (12 -> 5, 8 -> 1), the false error `g1-pad-devices` avoids in its own LVS by not merging them. Top level: "Netlists do not match", 189 = 189 devices, 264 vs 265 nets, the same unmatched `vdd3v3` / `vss3v3` nets as the harness run 4 with the placeholder pads (not slot 16) |
| Magic/netgen LVS of the pad GDS against the pad `.spice` | match, both pads, after the rail straps (session `g1-pad-devices`, accepted by the coordinator, `migration` 766e98a) |
| KLayout PDK DRC of the pad GDS | only `PL.8` and `DCF.1a` (die coverage) (same source) |
| 75 um fallback, fork `custom_padframe` @ `c66d733`, before the rail straps | the same steps pass; the pad-frame LVS then failed at cell level for both pads (split rail bands, fixed by the straps) |

## What is not verified

- Any slot circuit: there is none yet. Full-chip DRC (`make drc-final`, about 5 hours) and the chip LVS were not run.
- The pads as circuits: the pad amplifiers are not in the pads; the pins are open. Fill and DRC of the whole slot
  with circuits under the art.
- `make setup-custom` as a whole: it still exits 1 for every `config.txt` (it counts the PDK pad
  `gf180mcu_ocd_io__asig_5p0` as custom; fork `handoff/CHANGES_FOR_TIM.md` section 6, item 7).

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
