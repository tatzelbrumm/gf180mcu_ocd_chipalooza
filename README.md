# chipalooza_test_harness

Scripts used in the cloud container for Chipalooza #3 run 13 and for testing the branch `custom_pads_on_main`
(fork `tatzelbrumm/gf180mcu_ocd_chipalooza`). Everything runs on Linux in the cloud container; paths such as
`/var/tmp/...` and `/home/user/run13/...` are the ones used there and are not adjusted.
Times in all logs are UTC.

## tests/ (new, 15 Dec 2026)
- `build_overlay_ocd_io_mag.sh <base PDK_ROOT> <gf180mcu_ocd_io checkout> <new PDK_ROOT>` builds a PDK overlay whose
  `gf180mcu_ocd_io/mag` is the top-level `magic/*.mag` of the repository `RTimothyEdwards/gf180mcu_ocd_io`
  (checkout used: commit `fead0c4`, main branch, 7 Dec 2026). lib, verilog and xschem stay as installed (open_pdks `e7a6777`, files dated 23 Nov).
- `add_pad_views.py <overlay PDK_ROOT> <gf180mcu_ocd_io checkout>` (run after the builder) makes GDS, LEF and SPICE of the four pads
  asig_3p3, asig_3p3_minesd, asig_5p0_minesd and asig_noesd available: `gds/gf180mcu_ocd_io.gds` and `lef/gf180mcu_ocd_io.lef` are rebuilt
  from the 21 `cells/*/*_5lm` files of that repository (duplicate cell names checked identical: 0 mismatches; the installed asig_5p0 differs from
  the repository's by 10.5 um2, all other 16 cells are identical); `spice/gf180mcu_ocd_io.spice` is the installed file plus the 4 new
  subcircuits from `netlist/schematic/`. Checked: 21 top cells in the GDS, 5 asig macros in the LEF, netgen reads the SPICE file. NOT checked:
  an LVS or DRC run that uses the new views (the Makefile steps up to `wrappers` read only `mag/`; `lvs-*` read the SPICE file).
- `test_custom_pads_branch.sh <clone> <branch> <PDK_ROOT> <log prefix>` makes a throw-away detached worktree, runs
  `make clean-config config padframe wrappers` and checks that each pad type of `config.txt` is placed in
  `magic/gf180mcu_padframe.mag` (config count plus the fixed pads of the template: 4 x in_c, 4 x asig_5p0), that no pad cell
  is unreadable and that slot 16's ports exist. It does not run any later step (no extraction, LVS or DRC).

## results/
Run on `custom_pads_on_main` (9bfe610) with both overlays: with the installed pad library 12 x asig_3p3, 2 x asig_5p0_minesd and
4 x asig_noesd are placed 0 times (FAIL); with the pad library of RTimothyEdwards/gf180mcu_ocd_io (commit fead0c4) all 12 checks pass, also after add_pad_views.py (results/ *_all_views.*).

## run13_scripts/, tools/ (run 13 is stopped; see the artifacts branch chipalooza_artifacts_run13, results/RUN13_STATUS.md)
The step scripts, chains and log pusher used for run 13 (`custom_padframe`, slot 16 from `gf180_cm_slot16` d5da800, slot 14 pinned at 9f1934d)
and the older helper tools. Not generalised.
