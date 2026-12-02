# Run 7 steps (the exit code is NOT the verdict; see RUN7_RESULTS.md)

RUN ABORTED (wide-pad flow abandoned by the owner, 2026-12-02). State at publication stage 'stage2-aborted', 2026-12-02T14:32Z. Not run: pre-fill drc, sim, synth-hk, synth-ctrl, setup-custom.

| step | rc | seconds |
|---|---|---|
| submodules | 0 | 2 |
| check | 2 | 0 |
| clean-config | 0 | 0 |
| config | 0 | 0 |
| padframe | 0 | 7 |
| wrappers | 0 | 2 |
| symbols | 0 | 0 |
| gds-slots | 0 | 0 |
| user-id | 0 | 1 |
| projects | 0 | 0 |
| projects-gds | 2 | 8 |
| gds-prefill | 0 | 260 |
| gds-final | 0 | 56 |
| extract-sch-top | 0 | 0 |
| extract-top | 0 | 1679 |
| lvs-top | 0 | 25 |
| extract-sch | 0 | 0 |
| lvs-verilog | 2 | 2 |
| extract-frame | 0 | 77 |
| lvs-frame | 0 | 7 |
| extract-padframe | 0 | 879 |
| lvs-padframe | 0 | 14 |
| drc-final | ABORTED 14:31 UTC after 2 h 19 min (wide-pad flow abandoned by the owner; logs/drc_aborted_wide_pad_flow_abandoned/) | |
