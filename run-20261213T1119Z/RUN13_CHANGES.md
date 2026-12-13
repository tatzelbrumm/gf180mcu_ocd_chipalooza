# Run 13: everything done by hand (not by a make step)

Base: fork `tatzelbrumm/gf180mcu_ocd_chipalooza` branch `main` at 092d981 (user: "Use the fork's main (for now)"). Run number 13 = next after the highest `chipalooza_artifacts_runN` on the fork (run12); the user did not name a number.

| # | what | why |
|---|---|---|
| 1 | fresh clone of the fork's `main` into /home/user/run13/gf180mcu_ocd_chipalooza | new run, run 5 and earlier untouched |
| 2 | PDK overlay /home/user/run13/pdk_overlay = copy of run 5's overlay (symlinks to /foss/pdks/gf180mcuD, plus libs.ref/gf180mcu_ocd_alpha_misc/mag -> misc/magic of a copy of RTimothyEdwards/gf180mcu_ocd_alpha at 0597ebd, /home/user/run13/gf180mcu_ocd_alpha); /var/tmp/env_run13.sh | /foss/pdks/gf180mcuD still has no gf180mcu_ocd_alpha_misc (checked 2026-12-13) |
| 3 | config.txt: `s16_version` `-  -` -> `main  d5da80011c455b9f32a1eb98b2c14fc85a1ab24c` (the other lines for slot 16 were already right on main: s16_source gf180_cm_slot16, s16_an[0] gf180mcu_IOPadSingle2Diff, s16_an[1] gf180mcu_IOPadDiff2Single) | user: use slot and pads of gf180_cm_slot16 commit d5da800 |
| 4 | `git submodule update --init` (3 dependencies: analog_switches c21d8c0, biasgen 96a93f8, por a6f16be) and `make projects` (16 slots cloned; make projects wrote the commit hashes of slots 1..18 into config.txt) before the chain, not inside it | user: import all available submodules; take what can be got, leave empty what cannot |
| 5 | step scripts /var/tmp/run13/{run_step13.sh,run13_step.sh,chain1.sh}: copies of run 5's with env, log dir and clone path changed; chain 1 checks slot 16 = d5da800 and md5 7ca0de4a before projects-gds | tools not edited |
