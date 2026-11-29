# Run 4: everything done by hand (not by a make step)

| # | what | why |
|---|---|---|
| 1 | PDK overlay /home/user/run4/pdk_overlay: symlinks to /foss/pdks/gf180mcuD (libs.tech, SOURCES, each libs.ref/*) plus libs.ref/gf180mcu_ocd_alpha_misc/mag -> misc/magic of RTimothyEdwards/gf180mcu_ocd_alpha at 0597ebd; PDK_ROOT points to it (/var/tmp/env_run4.sh) | handoff/MINESWEEPING_NOTES.md item 2: the cloud PDK has no gf180mcu_ocd_alpha_misc |
| 2 | after `make projects`: `mkdir -p dependencies/slot_16/gds && cp dummies/slot_16/gds/slot_16.gds dependencies/slot_16/gds/slot_16.gds`, both inside the run 4 clone. The source is the art slot_16.gds of custom_padframe (blob 6b9afe1b89906696aadff7da2eb00b958af15283, 733132 bytes); the script compares the hash of the copy and stops if it differs (log: art-copy.log) | handoff/MINESWEEPING_NOTES.md item 3: the slot 16 project has no slot_16.gds (its repository at e121c2c has no gds/ folder); the user asked for the art version |
| 3 | NOT DONE. A rebuild with the NDMY version of slot_16.gds in this clone (chain 3) was queued and then cancelled before it did anything, by the user's decision to treat the re-run as run 5 so that run 4's results are preserved. Nothing in this clone, in its logs or in /var/tmp/run4/v1_build was changed by it. See run 5 | |
