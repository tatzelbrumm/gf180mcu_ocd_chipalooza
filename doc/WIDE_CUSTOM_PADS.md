# Wide custom pads: a proposal for the harness

For the harness maintainer. From the owner of slot 16 (fork `tatzelbrumm/gf180mcu_ocd_chipalooza`), 2026-12-01.

## What and why

Slot 16's analog pads hold a class-AB amplifier each. The circuits do not fit a 75 x 350 um pad (about 13900 um2
needed against about 8000 um2 free under the rails of a gutted `gf180mcu_ocd_io` pad). Every pad of the frame stands
between runs of filler cells (95 um, `9 x fill10 + fill5`, on the left and right edges; 127 um on top and bottom). The
proposal: a custom pad may take the room of `n` `fill10` cells **on each side** and so be `75 + 20 n` um wide.

- One optional field per pad line in `config.txt`: `absorb=<n>`, e.g. `s16_an[1]:  my_pad  s16_an_1  absorb=3`.
- The bond pad stays centred in the wide cell, so it stays **exactly where it was**; **no other pad moves**; the `fill5`
  (or `brk5`) and `fill1` of every spacer run stay, so pads never abut. Up to 9 per side on the left/right edges, 12 on
  top/bottom; a run between two wide pads gives up both counts.
- The wide cell must carry the ring's Metal3 to Metal5 rails over its full width. `gf180mcu_padframe_fill10_rails`
  (`magic/` and `gds/`) is `fill10` with only Metal3, Via3, Metal4, Via4, Metal5 (XOR against the PDK cell: 0 on those
  layers), for the designer to place in the absorbed room; the space under it is free for the pad's circuits. The
  absorbed fillers' MOS decoupling between the rails is lost there.

## How to review: branch `wide-custom-pads` (from upstream `main` `fd1c3ba`)

Three small commits, no slot-specific files:

1. `eeb6596` the rails-only cell (`magic/gf180mcu_padframe_fill10_rails.mag`, `gds/gf180mcu_padframe_fill10_rails.gds`).
2. `135b8ad` `scripts/wide_pads.py` (new, about 150 lines) and three hooks in `scripts/parse_config.py` (+20 / -2):
   parse the optional field; check the pad cell's width (`FIXED_BBOX` of its `.mag` in `magic/custom_io/`, else LEF
   `SIZE`; a warning if no view is found yet); in `gen_padframe.tcl` replace the `place_spacers_<side>` line on each side
   of a wide pad by the `place_pad_<side>` lines that procedure would run, with `n` fewer `fill10`. **The template and
   its procedures are not changed.** Errors (bad field, wrong width, more stripes than a run has) stop `make config`.
3. `5719015` the field documented in the header of `config.txt` (comment only).

Evidence (runs in a clean clone, Magic 8.3.706, PDK gf180mcuD open_pdks `e7a6777`):

- **Default unchanged, byte for byte:** `make clean-config config` with the patched scripts on the unmodified
  `config.txt` (and on the comment-patched one) writes `scripts/gen_padframe.tcl`, `verilog/gl/gf180mcu_padframe.v` and
  `verilog/gl/chipalooza_frame_wrapper.v` identical (`cmp`) to those of the unpatched scripts; the console output is the
  same. Shown on upstream `main` and on the fork's `custom_padframe`.
- With `absorb=3` on two pads: the three runs beside them are written as 6, 3 and 6 + fill5 cells (`gen_padframe.tcl`);
  `absorb=x` stops `make config`.
- The expanded runs place the same cells as the procedures: `absorb=1` on a plain 75 um pad of the right edge moves the
  following pads by exactly 10 and 20 um (padframe inventory), as it must when the pad itself is not wider.
- Not run: full-chip DRC and LVS. A wide pad's own views (gds, lef, spice) come with the pad as for any custom pad.

Review risk: the only behaviour change is behind the new field. `wide_pads.py` duplicates the spacer composition of
`place_spacers_*` (`FILL10_PER_RUN` and `spacer_lines()`); if the template's runs change, that function must follow.

## Branch `wide-custom-pads-cm` (on the fork's `custom_padframe` `c66d733`): the owner's setup

The same three commits (cherry-picked, `parse_config.py` hooks re-applied to that branch's version), then:

4. `035b4f2` `custom_pads/tools`: `pad_abutment_check_custom.tcl` and `pad_edge_check.py --absorb <n>` accept the wide
   box (-10n, 0, 75+10n, 350); `make_wide_pad.py <lib> <cell> <n>` builds a wide pad from a 75 um one.
5. `ce71601` slot 16's placeholder pads at `absorb=3` (135 um). `make config padframe wrappers` pass; only those two
   pads and the runs beside them change, the bond pads stay at their old positions, the wrapper labels of slots 15, 16
   and 17 are unchanged; both custom-pad checks pass on the wide and the plain pads.
6. This note.

To take only the generic part: `git pull <fork> wide-custom-pads` (or cherry-pick its three commits) onto `main`.
