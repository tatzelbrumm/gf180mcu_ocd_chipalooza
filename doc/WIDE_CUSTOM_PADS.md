# Wide custom pads: a proposal for the harness

For the harness maintainer, from the owner of slot 16 (fork `tatzelbrumm/gf180mcu_ocd_chipalooza`), 2026-12-01.
Branch `wide-custom-pads` (generic, starts at upstream `main` `fd1c3ba`) and branch `wide-custom-pads-cm` (the owner's
setup, on the fork's `custom_padframe`). The first commits of both introduced a one-count version (`absorb=<n>`); the
later commits on top of them make it two counts per pad with the checks below. The history is kept as it was pushed.

## What and why

Slot 16's analog pads hold an amplifier each, which does not fit a 75 x 350 um pad (about 13900 um2 needed against
about 8000 um2 free under the rails of a gutted `gf180mcu_ocd_io` pad). Every pad of the frame stands between spacer
runs of filler cells (`9 x fill10 + fill5` = 95 um on the left and right edges, `12 x fill10 + fill5 + 2 x fill1` on top
and bottom). Proposal: a custom pad may take the room of whole `fill10` cells beside it.

- **One optional field** on the pad's `config.txt` line: `absorb=<lo>,<hi>`, the `fill10` count taken on the pad's own
  low-x and high-x side (pad-local, as in the cell); `absorb=<n>` is short for `<n>,<n>`. Example:
  `s16_an[1]:  my_pad  s16_an_1  absorb=4,4`.
- The pad cell has the abutment box `(-10 lo, 0, 75 + 10 hi, 350)`: **its bond pad stays exactly where the 75 um pad had
  it, and no other pad moves.** Whole `fill10` cells only; the `fill5` / `fill1` of every run stay, so pads never abut.
- **Buses by abutment only:** the wide cell places `gf180mcu_padframe_fill10_rails` (the PDK `fill10` with only Metal3,
  Via3, Metal4, Via4, Metal5) exactly where the `fill10` cells were; no straps. The rails cell is **generated** in
  `magic/` from the PDK's `fill10` by `scripts/gen_fill10_rails.tcl` (sourced by `gen_padframe.tcl` only when a wide pad
  is declared; also runnable alone), instead of committing a 712 KB GDS and a 29900-line `.mag`. If the generated
  `magic/*.mag` of the frame are committed, commit `magic/gf180mcu_padframe_fill10_rails.mag` with them. Below the
  rails the room is free for the pad's circuits; the absorbed fillers' MOS decoupling between the rails is lost.
- `scripts/make_wide_pad.py <pad.mag> <lo> <hi>` builds `<cell>_w<lo>_<hi>`: it **instances** the 75 um pad unchanged
  (so the pad keeps its own views and its GDS) plus the stripes, and repeats the pad's port labels (sticky boxes) so the
  frame generator finds the pins.
- `make config` **refuses**: two pads taking more from one run than it has (the message names the run and both pads);
  any absorption from a run holding the ring break `brk5` (on Metal3-5 it keeps only the two VSS bands and cuts all
  DVDD, DVSS and VDD bands: the two `brk5` of the frame, in runs 17 and 82, separate the bottom edge's housekeeping
  domain from the project domain); a pad cell whose abutment box does not match the field (FIXED_BBOX of its `.mag` in
  `magic/custom_io/`, else LEF width; a warning if no view exists yet); a malformed field.

## How to review (generic branch)

`scripts/wide_pads.py` (new) and three hooks in `scripts/parse_config.py`; `scripts/gen_fill10_rails.tcl` (new);
`scripts/make_wide_pad.py` (new); README ("Wide custom pads") and a comment in the `config.txt` header. **The template
is not changed**: the `place_spacers_<side>` line beside a wide pad is replaced in `gen_padframe.tcl` by the
`place_pad_<side>` lines that procedure would run, with fewer `fill10`, so `wide_pads.py` repeats the composition of
`place_spacers_*` (`FILL10_PER_RUN`, `spacer_lines()`), which must follow if the template's runs change.

## Evidence (Magic 8.3.706, PDK gf180mcuD open_pdks e7a6777)

- **Default byte for byte:** `make clean-config config` with the patched scripts on the unmodified `config.txt` writes
  `scripts/gen_padframe.tcl`, `verilog/gl/gf180mcu_padframe.v` and `verilog/gl/chipalooza_frame_wrapper.v` identical
  (`cmp`) to those of the unpatched scripts, same console output; on upstream `main` and on `custom_padframe`.
- Refusals shown: `absorb=5,5` on two pads sharing a 9-cell run stops `make config` naming the run and both pads; a run
  with `brk5` is refused (direct call; no dedicated pad is next to a `brk5` today).
- Owner's setup (slot 16 at `absorb=4,4`, 155 um): `make config padframe wrappers` pass; only the two pads and the runs
  beside them change, the bond pads stay, the wrapper labels of slots 15, 16 and 17 are unchanged, both custom-pad
  checks pass. **Extraction** (Magic `extract all`, `ext2spice lvs`) of the frame segment from `vss3v3_5` to
  `s15_an[1]` (19 cells, both wide pads): DVDD, DVSS, VDD and VSS are one net each across all 19 cells.
- `make_wide_pad.py` on the gutted pads (with GDS views): flat XOR of the wide cell against the 75 um pad over the pad's
  area is 0 on every mask layer (ESD_MK 24/5 included); only the repeated pin boxes appear on the label datatype 36/10;
  the stripes equal four `fill10`'s rails.
- Not run: frame LVS, DRC, full-chip DRC.
