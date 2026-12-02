# Wide custom pads

A custom pad from `scripts/setup_custom.sh` (standard 75 x 350 um cell in `magic/custom_io/`) may put circuits under the
ring's rails in the room of whole `fill10` cells beside it: `absorb=<lo>,<hi>` at the end of its `config.txt` line
(`absorb=<n>` = `<n>,<n>`). `make config` (`scripts/parse_config.py`) replaces those `fill10` in `gen_padframe.tcl` by
`gf180mcu_padframe_fill10_rails` (the PDK `fill10` with Metal3-Metal5 only, made by `make padframe`), so buses run on by
abutment and no pad or bond pad moves; it refuses overlap between two pads' claims on one run, any claim on a run with
`brk5`, and a non-standard pad size. Without `absorb=` every generated file is byte-identical (`cmp`). No new scripts
and no new make targets; the template is unchanged.
