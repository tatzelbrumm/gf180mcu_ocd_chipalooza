# custom_pads: custom pads for the dedicated slot pads

Pad cells that are not in the PDK but can be chosen for an `s<N>_an[k]` position in `config.txt`.

## The custom pad class (`scripts/parse_config.py`)

A custom pad is any module in `custom_pads/<lib>/verilog/*.v` (files named `*__blackbox*` are skipped). It must have:

- the size of the `gf180mcu_ocd_io` pads: abutment box 75 x 350 um, the same rails on both side edges;
- supply pins `DVDD DVSS VDD VSS`, connected by the padframe template (5 V ring, 3.3 V ring);
- one bond pad pin `pad` (or `PAD`), connected to the chip pin `s<N>_an[k]`;
- any number of core-side pins, each labelled on Metal2 reaching the core edge (y = 350 um, pad-local) and with its
  direction (as seen from the pad) declared in the verilog module. Pin `<p>` of the pad at `s<N>_an[k]` becomes the
  core signal `<signal name>_<p>` (signal name from `config.txt`, e.g. `s16_an_0_outp`): a port of
  `gf180mcu_padframe` (at the end of its port list), a Metal3 label at the core edge and so a pin of the slot wrapper.

## gf180_cm_io (slot 16)

| Cell | Slot position | Core-side pins (direction seen from the pad) |
| --- | --- | --- |
| `gf180mcu_IOPadSingle2Diff` | `s16_an[0]` | `outn outp vref vbp vcm` in, `x y xc yc` out |
| `gf180mcu_IOPadDiff2Single` | `s16_an[1]` | `en_hvd vabp a vcn2 b vabn` in, `vfb` out |

Sources of the views:
- `gds/*.gds.gz`, `lef/*.lef`: copies of `pads/<pad>/` of the slot 16 hand-over repository
  `tatzelbrumm/gf180_cm_slot16` at `d5da80011c455b9f32a1eb98b2c14fc85a1ab24c` (the GDS files decompress to the harness
  GDS of `tatzelbrumm/gf180_cm_ip__single2diff2single`, git blobs `19044309` (input) and `f6987ef4` (output)).
- `spice/gf180_cm_io.spice`: the two hand-over `.spice` files one after the other (the LVS scripts read this file name).
- `mag/*.mag`, `verilog/*.v`: `macros/<pad>/harness/gf180_cm_io/` of `tatzelbrumm/gf180_cm_ip__single2diff2single` at
  `4e98f458` (input pad) and `97e60046` (output pad); the hand-over repository has no Magic or verilog views.

Where the flow reads them: `scripts/parse_config.py` (verilog), `scripts/gen_padframe_template.tcl` and
`scripts/layout_setup.tcl` (Magic search path `../custom_pads/gf180_cm_io/mag`), `validate/run_lvs_ocd_chipalooza.sh` and
`validate/run_lvs_padframe.sh` (spice). The flow of `scripts/setup_custom.sh` (views imported from the slot's `pads/` into
`magic/custom_io`) is separate and unchanged.

Not updated (hand-maintained files, still naming `s16_an[0:1]` as the slot 16 pins): `verilog/rtl/chipalooza_frame.v`,
`verilog/rtl/slot16_wrapper.v`, `xschem/chipalooza_frame.sch`, `xschem/gf180mcu_ocd_chipalooza.sch`, `netlist/*`. LVS of the
frame and of the chip will not match for slot 16's pads until they are.
