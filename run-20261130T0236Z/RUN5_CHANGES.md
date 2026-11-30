# Run 5: everything done by hand (not by a make step)

| # | what | why |
|---|---|---|
| 1 | PDK overlay /home/user/run5/pdk_overlay: symlinks to /foss/pdks/gf180mcuD (libs.tech, SOURCES, each libs.ref/*) plus libs.ref/gf180mcu_ocd_alpha_misc/mag -> misc/magic of RTimothyEdwards/gf180mcu_ocd_alpha at 0597ebd; PDK_ROOT points to it (/var/tmp/env_run5.sh) | handoff/MINESWEEPING_NOTES.md item 2: the cloud PDK has no gf180mcu_ocd_alpha_misc |
| 2 | config.txt, before any make step: `s16_source` https://github.com/tatzelbrumm/gf180_cm_ip__single2diff2single -> https://github.com/tatzelbrumm/gf180_cm_slot16; `s16_version` `-  -` -> `main  0033b252f692557745f122a4a7292470979a73c6` | the user's decision: the hand-over repository is the slot 16 source; make projects then checks it out into dependencies/slot_16 and get_project_gds.sh finds final/gds/slot_16.gds there (no hand copy of the file this time) |
