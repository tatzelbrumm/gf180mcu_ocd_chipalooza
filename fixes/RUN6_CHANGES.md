# Run 6: everything done by hand (not by a make step)

Run by the session h-harness of tatzelbrumm/gf180_cm_ip__single2diff2single (gf180mcuD migration) on the owner's request
(relayed by the coordinator, 2026-12-01 23:50 UTC). Fresh clone of branch `slot16-wide-gutted-pads` (`7019c7a`).

| # | what | why |
|---|---|---|
| 1 | PDK overlay `/var/tmp/run6/pdk_overlay`: symlinks to `/foss/pdks/gf180mcuD` (`libs.tech`, each `libs.ref/*`) plus `libs.ref/gf180mcu_ocd_alpha_misc/mag` -> `misc/magic` of `RTimothyEdwards/gf180mcu_ocd_alpha` at `0597ebd`; `PDK_ROOT` points to it | as runs 3-5 (`handoff/MINESWEEPING_NOTES.md` item 2): the cloud PDK has no `gf180mcu_ocd_alpha_misc` |
| 2 | `config.txt` before any make step: `s16_source` -> `file:///var/tmp/run6/gf180_cm_slot16`, `s16_version` -> `main 0662b7b262f3eaf23db953c1f04e8b7928fa8a9a` (`config_s16.diff`) | the slot 16 project is the wide-pad package `handoff/gf180_cm_slot16` of `tatzelbrumm/gf180_cm_ip__single2diff2single` branch `claude/h-harness` @ `e0c1cac` (+ `LICENSE`), as a local git repository with that content at its root (one commit `0662b7b`). Not yet in `tatzelbrumm/gf180_cm_slot16` (the owner pushes it there). The design repository itself cannot be the source: it holds two `slot_16.gds`, which `get_project_gds.sh` rejects |
| 3 | git's `file` transport allowed for the make steps (`GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=protocol.file.allow GIT_CONFIG_VALUE_0=always`) | `make projects` clones submodules; git refuses `file://` submodules by default |
| 4 | `extract-top` and `lvs-top` rerun with `ulimit -n 1024` (first attempt: `failed_fd_limit/` in the logs) | the first `extract-top` aborted after 6 s: Magic `*** bit out of range 0 - FD_SETSIZE on fd_set ***: terminated` at cell `vert_power_connect` (rc 0 reported by make, no netlist written); this container's open-file limit is 20000, Magic 8.3.706 under Tcl 8 warns that above 1024 "this may cause runtime issues". `lvs-top` had then failed for the missing netlist. Environment, not harness |
| 5 | `drc-final` started right after `gds-final`, in parallel with the extraction and LVS chain | time; as in run 3 |
| 6 | `drc-final` NOT completed: the first attempt (started 23:58:52 UTC) died with the container restart at about 01:45 UTC 2026-12-02, in rule V4.1 (partial log `failed_container_restart/drc-final.log`); a restart at 01:46 UTC was stopped at about 01:55 UTC on the owner's word ("don't bother about restarting drc-final"; partial log `drc_restart_stopped/drc-final.log`) | the container was restarted at about 01:45 UTC while the first `drc-final` was in rule V4.1 (it had started at 23:58:52 UTC); the DRC process died with it. KLayout 0.30.12 before and after |

Not changed: no harness script, no project file. Slot 13 empty (repository not clonable anonymously), as in runs 3-5.
