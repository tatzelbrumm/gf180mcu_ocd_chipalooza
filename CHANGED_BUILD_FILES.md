# Build files changed from Tim's main (`origin/main`) on `tatzelfork/wide-custom-pads`

No new scripts or make targets; without `absorb=` in `config.txt` the generated files are byte-identical to Tim's (`cmp`).

| file | status | what changed | take with |
|---|---|---|---|
| `scripts/parse_config.py` | modified | optional `absorb=<lo>,<hi>` on a custom pad line: a 75 um pad gets rails-only fill10 in the absorbed room of `gen_padframe.tcl` (cell made from the PDK fill10 during `make padframe`), a 75 + 10(lo+hi) um pad with its own rails gets the fill10 left out; refuses overlap, `brk5` runs and other widths | `git checkout tatzelfork/wide-custom-pads -- scripts/parse_config.py` |
| `config.txt` | modified | comment only: the `absorb=` field | `git checkout tatzelfork/wide-custom-pads -- config.txt` |
| `README` | modified | section "Wide custom pads" | `git checkout tatzelfork/wide-custom-pads -- README` |
| `doc/WIDE_CUSTOM_PADS.md` | new | short description, not used by make | `git checkout tatzelfork/wide-custom-pads -- doc/WIDE_CUSTOM_PADS.md` |
