# chipalooza_test_harness

Scripts used in the cloud container for Chipalooza #3 run 13 and for testing the branch `custom_pads_on_main`
(fork `tatzelbrumm/gf180mcu_ocd_chipalooza`). Everything runs on Linux in the cloud container; paths such as
`/var/tmp/...` and `/home/user/run13/...` are the ones used there and are not adjusted.
Times in all logs are UTC.

## tests/ (new, 15 Dec 2026)
- `build_overlay_upstream_io.sh <base PDK_ROOT> <upstream checkout> <new PDK_ROOT>` builds a PDK overlay whose
  `gf180mcu_ocd_io/mag` is the top-level `magic/*.mag` of upstream `RTimothyEdwards/gf180mcu_ocd_io`
  (checkout used: `fead0c4`, 7 Dec 2026). gds, lef, spice, lib, verilog and xschem stay as installed (open_pdks `e7a6777`,
  files dated 23 Nov), so LVS/GDS for the four new pads are NOT covered.
- `test_custom_pads_branch.sh <clone> <branch> <PDK_ROOT> <log prefix>` makes a throw-away detached worktree, runs
  `make clean-config config padframe wrappers` and checks that each pad type of `config.txt` is placed in
  `magic/gf180mcu_padframe.mag` (config count plus the fixed pads of the template: 4 x in_c, 4 x asig_5p0), that no pad cell
  is unreadable and that slot 16's ports exist. It does not run any later step (no extraction, LVS or DRC).

## results/
Run on `custom_pads_on_main` (9bfe610) with both overlays: with the installed pad library 12 x asig_3p3, 2 x asig_5p0_minesd and
4 x asig_noesd are placed 0 times (FAIL); with the upstream pad library all 12 checks pass.

## run13_scripts/, tools/
The step scripts, chains and log pusher used for run 13 (`custom_padframe`, slot 16 from `gf180_cm_slot16` d5da800, slot 14 pinned at 9f1934d)
and the older helper tools. Not generalised.
