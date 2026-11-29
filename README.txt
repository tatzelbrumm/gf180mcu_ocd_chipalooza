Run 3: minesweeping run of branch custom_padframe of tatzelbrumm/gf180mcu_ocd_chipalooza (base commit in BASE_COMMIT.txt), in a fresh clone, 7 projects placed (slots 2, 4, 6, 7, 15, 16, 17).
final_gds/, prefill_gds/: xz chunks + gds_unpack.sh (see MANIFEST.txt in each). The final GDS has the top cell gf180mcu_ocd_chipalooza (not renamed).
mag_files.tar.xz: magic/*.mag and archive/*.mag of the run. config.txt.run3, user_projects.tcl: the config and placements used.
fixes/: RUN3_CHANGES.md (every change made by hand and why), the two hand-edit patches, NOTE_FOR_TIM_top_cell_name.md. results/: journal and (when available) DRC and LVS results.
Status: see results/RUN3_RESULTS.md (updated with each push); drc-final finished at 07:44 UTC on 2026-11-29 (3296 violations in 18 rules; files in results/).
Logs of the run: branch chipalooza_logs, the newest run directory.
