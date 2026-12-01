# Wide custom pads: a proposal for the harness

For the harness maintainer, from the owner of slot 16 (fork `tatzelbrumm/gf180mcu_ocd_chipalooza`), 2026-12-01.

## What and why

Slot 16's analog pads hold an amplifier each, which does not fit a 75 x 350 um pad (about 13900 um2 needed against
about 8000 um2 free under the rails of a gutted `gf180mcu_ocd_io` pad). Every pad of the frame stands between spacer runs
of filler cells (`9 x fill10 + fill5` = 95 um on the left and right edges, `12 x fill10 + fill5 + 2 x fill1` on top and
bottom). Proposal: a custom pad may take the room of whole `fill10` cells beside it.

- **One optional field** on the pad's line in `config.txt`: `absorb=<lo>,<hi>`, the `fill10` count taken on the pad's own
  low-x and high-x side (pad-local, as in the cell). Example: `s16_an[1]:  my_pad  s16_an_1  absorb=4,4`.
- The pad cell has the abutment box `(-10 lo, 0, 75 + 10 hi, 350)`: **its bond pad stays exactly where the 75 um pad had
  it, and no other pad moves.** Whole `fill10` cells only; the `fill5` / `fill1` of every run stay, so pads never abut.
- The wide cell carries the ring's Metal3 to Metal5 buses over its whole width **by abutment only**: it places
  `gf180mcu_padframe_fill10_rails` (new, `magic/` and `gds/`: `fill10` with only Metal3, Via3, Metal4, Via4, Metal5;
  XOR against the PDK cell 0 on those layers) in the absorbed room, exactly where the `fill10` cells were. Below the
  rails the room is free for the pad's circuits. The absorbed fillers' MOS decoupling between the rails is lost.
- `make config` **refuses**: two pads taking more from one run than it has (the message names both pads and the run);
  any absorption from a run holding the ring break `brk5` (it separates the housekeeping supply domain of the bottom
  edge from the project domain: `brk5` continues only the two VSS bands and cuts every DVDD, DVSS and VDD band); a pad
  cell whose abutment box does not match the field (FIXED_BBOX of its `.mag` in `magic/custom_io/`, else LEF width;
  a warning if no view exists yet); a malformed field.

## Branch 1, generic: `wide-custom-pads` on upstream `main` `fd1c3ba`

Five small commits, no slot-specific files:

1. Rails-only fill10 (`magic/gf180mcu_padframe_fill10_rails.mag`, `gds/gf180mcu_padframe_fill10_rails.gds`).
2. `parse_config.py`: three hooks (+20 / -2) and `scripts/wide_pads.py` (new, 179 lines). In `gen_padframe.tcl`
   the `place_spacers_<side>` line on each side of a wide pad is replaced by the `place_pad_<side>` lines that procedure
   would run, with fewer `fill10`. **The template is not changed.**
3. `scripts/make_wide_pad.py <pad.mag> <lo> <hi>`: builds the wide cell from a 75 um pad (`.mag`), with the rails cell.
4. `README` ("Wide custom pads", after the pad types) and a comment in the `config.txt` header.
5. This note.

**Default unchanged, byte for byte:** `make clean-config config` with the patched scripts on the unmodified `config.txt`
(and on the one with the new comment) writes `scripts/gen_padframe.tcl`, `verilog/gl/gf180mcu_padframe.v` and
`verilog/gl/chipalooza_frame_wrapper.v` identical (`cmp`) to those of the unpatched scripts, with the same console
output. Review risk: everything is behind the new field; `wide_pads.py` repeats the spacer composition of
`place_spacers_*` (`FILL10_PER_RUN`, `spacer_lines()`), which must follow if the template's runs change.

## Branch 2, the owner's setup: on the fork's `custom_padframe` `c66d733`

The same commits (the `parse_config.py` hooks re-applied to that branch's version), then the fork's custom-pad checks
(`custom_pads/tools/pad_abutment_check_custom.tcl`, `pad_edge_check.py --absorb <lo>,<hi>`) taught the wide box, and
slot 16's two placeholder pads at `absorb=4,4` (155 um). Results: `make config padframe wrappers` pass (only the known
missing-logo line of this PDK); only those two pads and the runs beside them change; their bond pads stay; the slot
15, 16 and 17 wrapper labels are unchanged; both checks pass; the Metal3, Metal4 and Metal5 buses run through the
segment from `vss3v3_5` to `s15_an[1]` as 18 unbroken bands each, the same as in the unchanged frame; `absorb=5,5` on
both pads stops `make config` (run 74 has 9 `fill10`, the two pads would take 10). Not run: frame LVS, DRC.

To take only the generic part: `git pull <fork> wide-custom-pads` or cherry-pick its five commits onto `main`.
