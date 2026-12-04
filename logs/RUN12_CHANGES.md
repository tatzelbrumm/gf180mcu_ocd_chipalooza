# Run 12: every change made by hand (scratch clone `/var/tmp/run12/gf180mcu_ocd_chipalooza`; session h-harness)

Base Tim's `main` `76eea2f`, checked out fresh. Nothing pushed to the fork or to Tim's repository; no tags. Driver:
`tools/run12.sh` (restart-safe), steps `tools/step.sh`, DRC `tools/drc_chunks.sh`; copies in `tools/` here.

| # | Change | Same as run 11 item |
| --- | --- | --- |
| 1 | `config.txt`: `s16_version` `main 914eea3eb44d99a6e4e25f6fe1c8496bb35579e6`; `s16_an[0]` `gf180mcu_IOPadSingle2Diff`, `s16_an[1]` `gf180mcu_IOPadDiff2Single` (`config_s16.diff`). `s16_source` unchanged (`https://github.com/tatzelbrumm/gf180_cm_slot16`) | 1 (run 11 used a local copy of the package) |
| 2 | PDK overlay `/var/tmp/run7/pdk_overlay` (SRAM `cdl/` link, `gf180mcu_ocd_alpha_misc/mag` from `RTimothyEdwards/gf180mcu_ocd_alpha` `0597ebd`) | 6 |
| 3 | before `extract-top`: `PATCH_extract_top_locking.patch` (md5 `54f36150…`), `locking disable` in `magic/run_extract_chipalooza_top.sh` | 3 |
| 4 | after `lvs-top` as committed: the PDK's `gf180mcu_ocd_io.spice` (md5 `789f10c5…`) as `netlist/schematic/gf180mcu_ocd_io.spice` | 5 |
| 5 | option A: `lvs_scripts.patch` (`d2ddae25…`), the template part of `pad_pins.patch` (`9ba0e64b…`), `rename_pad_pins.py` (`cd071edb…`, 344 pin connections), `sram_spice_path_222528f.patch` (`d4af5ff1…`); whole effect `A_applied.diff` | 7 |
| 6 | option A+: two `readnet spice` lines for the delivered pads' spice (`dependencies/slot_16/pads/…`), one `lvs-top` run, then back to A (`Aplus_applied.diff`, `tools/aplus.py`) | 8 |
| 7 | `drc-final`: the harness's KLayout command with `-rd topcell=gf180mcu_ocd_chipalooza`, in 19 deck groups, 2 at a time (`tools/drc_chunks.sh`, `CHUNKS.txt`), started after `gds-final` in parallel with the extraction | 9 to 11 |
