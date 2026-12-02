# Run 6 results (interim: the long steps are still running; this file is replaced at the final stage)

Finished and read so far (2026-12-02, about 00:20 UTC):

- submodules .. gds-final: as in run 5. projects-gds placed 7 projects (slots 2, 4, 6, 7, 15, 16, 17); no slot GDS for
  slots 1, 5, 8, 11, 13, 14, 18 (exit 2, as in run 5).
- slot 16: the wide pads `_w4_4` placed by padframe with absorb=4,4; slot_16 from the wide-pad package.
- extract-top: first attempt aborted by Magic (`FD_SETSIZE`, open-file limit of the container), rerun with
  `ulimit -n 1024` (fixes/RUN6_CHANGES.md item 4); lvs-top follows it.
- drc-final: running (started 23:58:52 UTC).
