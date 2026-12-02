# Build files changed from Tim's gf180mcu_ocd_chipalooza

Fork `tatzelbrumm/gf180mcu_ocd_chipalooza`. One line per file; `.mag` / `.gds` / `.lef` / `.spice` / custom pad cells are not listed.
Inspect a file: `git diff <before-commit> <branch> -- <file>`. Take a file: `git checkout <branch> -- <file>`.

## A. Branch `wide-custom-pads` against Tim's `main` `fd1c3ba` (generic, for Tim)

| file | status | before (blob at `fd1c3ba`) | after (blob at `wide-custom-pads`) | changed by |
|---|---|---|---|---|
| `README` | modified | ca29731 | 38c1305 | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, gen |
| `config.txt` | modified | ced1506 | e4339ad | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, gen;config.txt: document the optional absorb=<n> field (comment only) |
| `doc/WIDE_CUSTOM_PADS.md` | new | - | bfe7b67 | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, gen;doc/WIDE_CUSTOM_PADS.md: note for the harness maintainer |
| `scripts/gen_fill10_rails.tcl` | new | - | 0698977 | Rails-only fill10 made from the PDK at padframe time, not committed |
| `scripts/make_wide_pad.py` | new | - | 21105d8 | make_wide_pad.py: two counts;  instance the pad instead of copying it |
| `scripts/parse_config.py` | modified | b140a4a | b0f5d28 | Rails-only fill10 made from the PDK at padframe time, not committed;wide_pads.py: two counts per pad, absorb=<lo>,<hi>;  no overlap, no ri;parse_config.py: optional absorb=<n> for wide custom pads |
| `scripts/wide_pads.py` | new | - | 76c6c50 | Rails-only fill10 made from the PDK at padframe time, not committed;wide_pads.py: two counts per pad, absorb=<lo>,<hi>;  no overlap, no ri;parse_config.py: optional absorb=<n> for wide custom pads |

`scripts/parse_config.py` is the only build script of Tim's that changes. Without an `absorb=` field in `config.txt` the generated
`gen_padframe.tcl`, `gf180mcu_padframe.v` and `chipalooza_frame_wrapper.v` are byte-identical to Tim's (checked with `cmp` on `fd1c3ba` and `c66d733` when the branch was built; rerun with `make config` on Tim's `config.txt` and `cmp` against his `scripts/gen_padframe.tcl`).
New files needed by it: `scripts/wide_pads.py` (imported by scripts/parse_config.py), `scripts/gen_fill10_rails.tcl` (sourced by the generated gen_padframe.tcl when a pad has absorb=), `scripts/make_wide_pad.py` (builds a wide pad cell from a 75 um one; not called by make). Not needed by make: `README`, `config.txt` (comment only), `doc/WIDE_CUSTOM_PADS.md`.
