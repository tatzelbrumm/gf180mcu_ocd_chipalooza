# Run 14: everything done by hand (not by a make step). Times UTC.

Fork `tatzelbrumm/gf180mcu_ocd_chipalooza`, branch **custom_pads_on_main** at 9bfe610 (based on that fork's `main` eb7cb7c), fresh clone in /home/user/run14/gf180mcu_ocd_chipalooza.
User decisions (2026-12-15): slot 16 newest; pin slot 14; all steps; new folders; run 13's folders may be deleted if the disk runs full.

| # | what | why |
|---|---|---|
| 1 | PDK overlay /home/user/run14/pdk_overlay = copy of /home/user/run13/pdk_overlay_upstream_io: symlinks to the installed PDK (/foss/pdks/gf180mcuD, open_pdks e7a6777) except gf180mcu_ocd_alpha_misc/mag (copy of RTimothyEdwards/gf180mcu_ocd_alpha at 0597ebd, in /home/user/run14/gf180mcu_ocd_alpha) and gf180mcu_ocd_io/{mag,gds,lef,spice} (built from RTimothyEdwards/gf180mcu_ocd_io, main, commit fead0c4; script tests/add_pad_views.py etc. in branch chipalooza_test_harness of the fork) | installed PDK lacks alpha_misc and the pads asig_3p3, asig_3p3_minesd, asig_5p0_minesd, asig_noesd |
| 2 | /var/tmp/env_run14.sh, /var/tmp/run14/{run_step14.sh,run14_step.sh,chain14.sh}: copies of run 13's with env, log dir (/var/tmp/runs14) and clone path changed; chain14.sh skips a step that already has an END line | |
| 3 | `git submodule update --init` (3 dependencies), log submodules.log | user (earlier): import all available submodules |
| 4 | config.txt: s14_version `-  -` -> `master  9f1934d592369f5bdeb7f54de8ca40ab95b4dcb0` before `make projects` | user: pin slot 14. The newest commit de70179 (13 Dec) has a $$$CONTEXT_INFO$$$ cell in gds/slot_14.gds that breaks gds-final (run 13) |
| 5 | `make projects` (275 s): wrote the commit hashes into config.txt; slot 16 `-` -> 197fb68cafaa330288b5f25e36e8500603667af7 (newest of tatzelbrumm/gf180_cm_slot16 at 03:15) | user: slot 16 newest |
| checked | custom_pads/gf180_cm_io gds, lef and spice (from the branch, taken from hand-over d5da800) are byte-identical to dependencies/slot_16/pads at 197fb68 (gds, lef: cmp; spice = the two files concatenated). mag/ and verilog/ of custom_pads are NOT in the hand-over repository and were copied from the design repository at the commits of d5da800: not checked against 197fb68 | |
| not done | hand-maintained files that still name s16_an[0:1] (custom_pads/README.md) | known; frame/top LVS will not match for them |
