# Build files changed from Tim's gf180mcu_ocd_chipalooza

Remotes: `origin` = Tim's repository, `tatzelfork` = tatzelbrumm/gf180mcu_ocd_chipalooza. Layout and view files (.mag, .gds, .lef, .spice) and the custom pad cells are not listed.
See a change: `git diff <before> <after> -- <file>`.

## Wide custom pads, for Tim

Before: `origin/main` (Tim's main of 2026-12-01). After: `tatzelfork/wide-custom-pads`. Without an `absorb=` field in `config.txt` the
generated `gen_padframe.tcl`, `gf180mcu_padframe.v` and `chipalooza_frame_wrapper.v` are byte-identical to Tim's (checked with `cmp` when the branch was built).

| file | status | role | what changed (commit messages) | take with |
|---|---|---|---|---|
| `README` | modified | build script / config: take | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, generated rails cell | `git checkout tatzelfork/wide-custom-pads -- README` |
| `config.txt` | modified | build script / config: take | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, generated rails cell; config.txt: document the optional absorb=<n> field (comment only) | `git checkout tatzelfork/wide-custom-pads -- config.txt` |
| `doc/WIDE_CUSTOM_PADS.md` | new | new, not used by make | README, config.txt, doc/WIDE_CUSTOM_PADS.md: two counts, refusals, generated rails cell; doc/WIDE_CUSTOM_PADS.md: note for the harness maintainer | `git checkout tatzelfork/wide-custom-pads -- doc/WIDE_CUSTOM_PADS.md` |
| `scripts/gen_fill10_rails.tcl` | new | new, needed: sourced by gen_padframe.tcl when a pad has absorb= | Rails-only fill10 made from the PDK at padframe time, not committed | `git checkout tatzelfork/wide-custom-pads -- scripts/gen_fill10_rails.tcl` |
| `scripts/make_wide_pad.py` | new | new tool, not called by make | make_wide_pad.py: two counts;  instance the pad instead of copying it | `git checkout tatzelfork/wide-custom-pads -- scripts/make_wide_pad.py` |
| `scripts/parse_config.py` | modified | build script / config: take | Rails-only fill10 made from the PDK at padframe time, not committed; wide_pads.py: two counts per pad, absorb=<lo>,<hi>;  no overlap, no ring break; parse_config.py: optional absorb=<n> for wide custom pads | `git checkout tatzelfork/wide-custom-pads -- scripts/parse_config.py` |
| `scripts/wide_pads.py` | new | new, needed: imported by parse_config.py | Rails-only fill10 made from the PDK at padframe time, not committed; wide_pads.py: two counts per pad, absorb=<lo>,<hi>;  no overlap, no ring break; parse_config.py: optional absorb=<n> for wide custom pads | `git checkout tatzelfork/wide-custom-pads -- scripts/wide_pads.py` |
