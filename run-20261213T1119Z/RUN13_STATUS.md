# Run 13: status when stopped (times UTC, 2026-12-15)

Run stopped at the user's instruction ("Run 13 is obsolete with Tim"). Nothing of it is running.

| step | result |
|---|---|
| check | START 21:08:46 make check END 21:08:46 rc=0 seconds=0  |
| config | START 21:08:53 make config END 21:08:54 rc=0 seconds=1  |
| padframe | START 21:08:56 make padframe END 21:09:05 rc=0 seconds=9  |
| wrappers | START 21:09:08 make wrappers END 21:09:10 rc=0 seconds=2  |
| gds-slots | START 21:09:16 make gds-slots END 21:09:16 rc=0 seconds=0  |
| projects | run (log: projects.log; no status file) |
| projects-gds | START 23:25:15 make projects-gds END 23:25:27 rc=2 seconds=12  |
| gds-prefill | START 23:25:31 make gds-prefill END 23:29:39 rc=0 seconds=248  |
| gds-final | START 23:29:43 make gds-final END 23:31:35 rc=0 seconds=112  |
| extract-sch-top | START 23:33:47 make extract-sch-top END 23:33:49 rc=0 seconds=2  |
| extract-top | START 23:33:52 make extract-top END 23:33:58 rc=0 seconds=6  |
| extract-sch | START 23:34:01 make extract-sch END 23:34:02 rc=0 seconds=1  |
| lvs-verilog | START 23:34:05 make lvs-verilog END 23:34:15 rc=2 seconds=10  |
| extract-frame | START 23:34:18 make extract-frame END 23:35:31 rc=0 seconds=73  |
| lvs-frame | START 23:35:34 make lvs-frame END 23:35:41 rc=0 seconds=7  |
| extract-padframe | START 01:58:04 make extract-padframe END 02:10:17 rc=0 seconds=733  |
| lvs-padframe | START 02:10:20, no end line (see below) |
| lvs-top | not run |
| drc-final | not run |

- lvs-padframe: started 02:10:20; its log (validate/comp_gf180mcu_padframe.out) ends at 02:10:49 with "Circuit 1 contains 267 nets, Circuit 2 contains 268 nets. *** MISMATCH ***", with no "LVS Done." line and no end line in the status file (earlier runs: 14 to 22 s, ending "LVS Done."). Not analysed.
- lvs-top and drc-final were not run.
- Container restarts during this run (uptime -s): 01:04:46, 01:29:41, 01:51:41, 02:35:07 (cause unknown); each killed the running chain, which was restarted by hand except after the last one.
- Not finished, not analysed: extract-sch-top/extract-sch "Unmatched subcircuit schematic pin direction" errors on s16_an_*, lvs-verilog rc 2.
