# gf180_cm_slot16: Chipalooza #3 delivery repository for slot 16 (PRELIMINARY)

Excerpt of `tatzelbrumm/gf180_cm_ip__single2diff2single` and `tatzelbrumm/gf180mcu_ocd_chipalooza` (branch `custom_padframe`): only what the GF180 harness
reads for slot 16. One branch, `main`. **Status: placeholders.** The slot layout has the 63 pins of `slot16_wrapper` and two art cells, and no
circuit. The two custom pads are copies of PDK digital pads whose new core-side pins are not connected inside the pad.

## What the harness reads

- `final/gds/slot_16.gds`: the slot layout, top cell `slot_16`, 1274.27 x 412.71 um. `scripts/get_project_gds.sh` looks in `final/gds/`, then
  `gds/`, then anywhere; **more than one `slot_16.gds` / `slot_16.gds.gz` is an error**, so there is exactly one.
- `pads/<pad>/<pad>.gds.gz` (required), `.lef`, `.spice` (optional): the custom pad cells, the views `scripts/setup_custom.sh` looks for
  (`final/<view>/`, `<view>/`, `pads/<pad name>/`). `pads/pads.txt` lists, per pad, the `config.txt` pad it replaces and its core-side pins.

`config.txt` lines for slot 16:

```
s16_source:  https://github.com/tatzelbrumm/gf180_cm_slot16
s16_an[0]:   gf180_cm_io__asig_in   s16_an_0
s16_an[1]:   gf180_cm_io__asig_out  s16_an_1
```

## What the layout contains

`final/gds/slot_16.gds` is a byte copy of the file of the art branch named in the table below. It is the dummy slot (for each of the 63 pins of
`gds/slot16_wrapper.gds`, a rectangle on the wrapper's pin layer, 2 um deep, with the same label; made by `dummies/slot_16/make_slot16_dummy.py` of the
harness branch `custom_padframe`) plus two art cells as instances in `slot_16`, no vias, no labels:
- `aloisius_art` at (70.0, 103.2) um: Metal1 to Metal5 (floating), `PMNDMY` (152/5) over its box, and a grid of 6936 drawn active squares
  (`COMP` 22/0, 1.1 um on a 2 um pitch) under one `Pplus` (31/0) rectangle: unconnected p+ substrate taps, no device, no contact, no metal connection.
  No `NDMY`. The grid is there so that the harness fill puts no dummy shape into the box.
- `papst_text` at (232.0, 187.7) um: Metal5 only, `PMNDMY` over its box and two `NDMY` (111/5) tiles 20.05 um apart. Per the art session, the fill
  leaves 6 dummy COMP squares in the gap between the tiles.

## Files and provenance

Byte copies, except `pads/*/*.spice` (one file per pad, cut out of the single source file).

| file here | source | source path | sha256 (of the file here) |
|---|---|---|---|
| `LICENSE` | `tatzelbrumm/gf180_cm_ip__single2diff2single` @ `e121c2c` | `LICENSE` | `a7fd04ca6fa87a80afd79015999a48e6e5db4966926af0a69182cb8c2d836d9f` |
| `final/gds/slot_16.gds` | `tatzelbrumm/gf180_cm_ip__single2diff2single` branch `art/aloisius-qsl` @ `bb7579555ccd969f2ec9eecae64f1ee167e6fb70` | `gds/slot_16.gds` (git blob `a17433f89b6fdc7314229e005e98f4ad4aaf14e6`) | `fd2faa82e1756649dea371d83730ab52364ce8569015558f4a7af319d3bbc334` |
| `pads/gf180_cm_io__asig_in/gf180_cm_io__asig_in.gds.gz` | `tatzelbrumm/gf180mcu_ocd_chipalooza` @ `c66d733` | `custom_pads/gf180_cm_io/gds/gf180_cm_io__asig_in.gds.gz` | `992b7aab8ee86f39c2e48b14b3dff8a3e7345cb118d12658797fa2b85474b602` |
| `pads/gf180_cm_io__asig_in/gf180_cm_io__asig_in.lef` | `tatzelbrumm/gf180mcu_ocd_chipalooza` @ `c66d733` | `custom_pads/gf180_cm_io/lef/gf180_cm_io__asig_in.lef` | `08a0ec0e86beb382b3df812786b1dcccfe10cfffe560f69678a3e6ead1bb3727` |
| `pads/gf180_cm_io__asig_in/gf180_cm_io__asig_in.spice` | `tatzelbrumm/gf180mcu_ocd_chipalooza` @ `c66d733` | `custom_pads/gf180_cm_io/spice/gf180_cm_io.spice`, the `.subckt gf180_cm_io__asig_in` block, with the two header comment lines | `2e717c425655f1bac19bcfc38b2712daf3d45265e991556c89ae19113d3dd2e4` |
| `pads/gf180_cm_io__asig_out/gf180_cm_io__asig_out.gds.gz` | `tatzelbrumm/gf180mcu_ocd_chipalooza` @ `c66d733` | `custom_pads/gf180_cm_io/gds/gf180_cm_io__asig_out.gds.gz` | `65a64a19999ab20c1e19a7ebc2feeb782e1e2c27ca33a9ed42793748d25de85e` |
| `pads/gf180_cm_io__asig_out/gf180_cm_io__asig_out.lef` | `tatzelbrumm/gf180mcu_ocd_chipalooza` @ `c66d733` | `custom_pads/gf180_cm_io/lef/gf180_cm_io__asig_out.lef` | `efe279e361de4197187b533d9971a5da0f98e42e123f9495ea91db286eabe00f` |
| `pads/gf180_cm_io__asig_out/gf180_cm_io__asig_out.spice` | `tatzelbrumm/gf180mcu_ocd_chipalooza` @ `c66d733` | `custom_pads/gf180_cm_io/spice/gf180_cm_io.spice`, the `.subckt gf180_cm_io__asig_out` block, with the two header comment lines | `0ad5e5dba15eef02c73408624242d544b5ab1d4fbcca1b5f8f3a5403e54ed1c5` |

## Checked here (2026-11-30)

- one candidate for `slot_16.gds` under this tree (the harness search); the git blob of the file equals the blob of the art branch's commit;
- top cell `slot_16`, 1274.27 x 412.71 um; 63 labels, same names and layers as `gds/slot16_wrapper.gds` of the harness, every pin shape overlaps the
  wrapper's pin shape; the labels are identical (name, layer, position) to those of the pins-only dummy;
- the file with the two art instances removed equals the pins-only dummy (blob `b147440a6763`) on every layer (XOR 0);
- cell contents as described above (shape counts per layer read from the file);
- pad pin order in `pads/pads.txt` = port order of the `.spice` files = pin order along the core edge in the `.lef` files.

## Not checked

- DRC and fill of this exact file by the maintainer of this repository: the art session reports KLayout-only checks (PDK deck, density and antenna; the
  fill script) with no rule newly violated against the plain dummy; its report is `art/slot_16_verify_report.md` on the art branch commit above.
- **Anything with Magic.** New in this file compared with earlier art files: drawn `COMP` and `Pplus` (about 6900 flat squares) in `aloisius_art`. How
  Magic reads and extracts them (substrate taps without contacts), and whether netgen still finds the pin lists of `slot_16` equivalent with a
  device-free reference netlist, is unknown.
- `scripts/setup_custom.sh` on these pads (the script is marked "not yet tested" in the harness, and counts every `s<N>_an` pad type as custom).
- Anything about a slot circuit (there is none yet).

Harness runs (branch `custom_padframe` of `tatzelbrumm/gf180mcu_ocd_chipalooza`, not Tim's `main`): logs in its `chipalooza_logs` branch.
