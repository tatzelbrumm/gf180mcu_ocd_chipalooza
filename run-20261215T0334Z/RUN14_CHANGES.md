# Run 14: everything done by hand (not by a make step). Times UTC, 2026-12-15.

Fork `tatzelbrumm/gf180mcu_ocd_chipalooza`, branch **custom_pads_on_main_s16_fix** at a67bf0a (= custom_pads_on_main 9bfe610, itself based on the fork's `main` eb7cb7c, plus one commit that replaces the bus s16_an[1:0] by the 16 named core-side pins of the two custom pads in the hand-maintained RTL, xschem symbol and schematics, scripts/fix_s16_pins.py). Fresh clone in /home/user/run14/gf180mcu_ocd_chipalooza.
User decisions: slot 16 newest; pin slot 14; all steps; new folders; run 13's folders may be deleted if the disk runs full.
History: a first run 14 attempt on 9bfe610 (without the s16 fix) was stopped by the user during gds-prefill and then scrapped; its clone and local logs were deleted at the user's order; its pushed logs stay in branch chipalooza_logs, folder run-20261215T0314Z. A second attempt (this branch) was scrapped by the user during `make projects` and un-scrapped by the user ("COMPLETELY UNSCRAP AN ATTEMPT THAT FOLLOWED"); `make projects` is simply run again in the same clone (script /var/tmp/run14/start14b.sh).

| # | what | why |
|---|---|---|
| 1 | PDK overlay /home/user/run14/pdk_overlay: symlinks to the installed PDK (/foss/pdks/gf180mcuD, open_pdks e7a6777) except gf180mcu_ocd_alpha_misc/mag (copy of RTimothyEdwards/gf180mcu_ocd_alpha at 0597ebd in /home/user/run14/gf180mcu_ocd_alpha) and gf180mcu_ocd_io/{mag,gds,lef,spice} (from RTimothyEdwards/gf180mcu_ocd_io, main, commit fead0c4; scripts in branch chipalooza_test_harness of the fork) | installed PDK lacks alpha_misc and the pads asig_3p3, asig_3p3_minesd, asig_5p0_minesd, asig_noesd |
| 2 | /var/tmp/env_run14.sh, /var/tmp/run14/{run_step14.sh,run14_step.sh,chain14.sh,publish14.sh,pack14.sh,tree14.sh,start14b.sh}: copies of run 13's with env, log dir (/var/tmp/runs14) and clone path changed; chain14.sh skips a step that already has an END line | |
| 3 | `git submodule update --init` (3 dependencies) | user (earlier): import all available submodules |
| 4 | config.txt: s14_version `-  -` -> `master  9f1934d592369f5bdeb7f54de8ca40ab95b4dcb0` before `make projects` | user: pin slot 14. The newest commit de70179 has a $$$CONTEXT_INFO$$$ cell in gds/slot_14.gds that breaks gds-final (run 13) |
| 5 | `make projects`: writes the commit hashes into config.txt (slot 16 newest of tatzelbrumm/gf180_cm_slot16) | user: slot 16 newest |
| config.txt | the slot 16 lines are already the names of the gf180_cm_slot16 README (s16_an[0] gf180mcu_IOPadSingle2Diff s16_an_0; s16_an[1] gf180mcu_IOPadDiff2Single s16_an_1): nothing changed | |
| checked | custom_pads/gf180_cm_io gds, lef, spice are byte-identical to dependencies/slot_16/pads at 197fb68 (first attempt). mag/ and verilog/ of custom_pads come from the design repository at the commits of d5da800: not checked against 197fb68 | |
| not done | slot 14 (in_c pad on s14_an[1]) and slot 10 (s10_an[0] vs vss3v3): lvs-verilog still differs there; verilog/gl/gf180mcu_ocd_chipalooza.v is stale for all slots | |
