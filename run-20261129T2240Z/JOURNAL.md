# Run 4 journal (minesweeping run of custom_padframe with the art slot_16.gds)

Started 2026-11-29 22:40 UTC, in the container where run 3 ran. Log directory /var/tmp/runs4 (run 3: /var/tmp/runs, untouched). Clone /home/user/run4/gf180mcu_ocd_chipalooza, branch custom_padframe at 4f8ec1b (single-branch clone). PDK overlay /home/user/run4/pdk_overlay (alpha_misc from RTimothyEdwards/gf180mcu_ocd_alpha at 0597ebd).
Decisions by the user (2026-11-29): the newest commit of every project repository (no pinning: config.txt has "s<N>_version: - -" and make projects takes what is current); the art slot_16.gds copied in by hand by me; slot 13 stays empty; results to chipalooza_artifacts_run4 (new branch, never an existing one), snapshot of the clone to custom_padframe_run4_tree after the run; run 3's branches are not touched; the Stop hook stays (the user decided).
Tools: run_step.sh copied to /var/tmp/run4/run_step4.sh with two lines changed (env file /var/tmp/env_run4.sh, log directory /var/tmp/runs4); the original is untouched.

