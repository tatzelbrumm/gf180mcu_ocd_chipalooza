# Note for Tim: the final GDS keeps the cell name of the pre-fill GDS, `make drc-final` looks for another (written 2026-11-29, for the user to forward when it fits)

Base: harness fork branch custom_padframe (f279e08), same behaviour on main (2f18cd4 and 9dcda7e checked by script text, not run on 9dcda7e).

## What happens
1. `make gds-final` (scripts/run_gen_filled_final_gds.sh, KLayout fill_all.rb) writes `gds/gf180mcu_ocd_chipalooza_final.gds.gz`. Inside, the top cell is still `gf180mcu_ocd_chipalooza` (the fill script only adds fill cells to the top cell; it never renames it).
2. `make drc-final` (validate/run_klayout_drc_final.sh) sets `PROJECT` (default `gf180mcu_ocd_chipalooza_final`), reads `../gds/${PROJECT}.gds.gz` and passes `-rd topcell=${PROJECT}`. KLayout stops with `Cell name gf180mcu_ocd_chipalooza_final not found in input layout`, writes no `.lyrdb`, and the script still exits 0, so `make` looks fine.
3. README step 10 says the final top level has its own cell name, by default `gf180mcu_ocd_chipalooza_final`, and that for a GF submission GF gives the name, to be set with `PROJECT`. The fill script has no such handling since commit bf1d19b ("correction to the fill generation method"), which replaced a Magic script that created a new top cell named `${PROJECT}` by the KLayout fill script.

## What was done in this run (the user chose this)
`validate/run_klayout_drc_final.sh` was changed so that the DRC asks for `TOPCELL` (default `gf180mcu_ocd_chipalooza`, the cell that is really in the file), while the file name still comes from `PROJECT`. Patch: fix_drc_final_topcell.patch.
It IGNORES the `PROJECT` convention: the DRC no longer checks that the top cell has the name `${PROJECT}`. A file whose top cell was not renamed for a submission would pass this check, and the name GF expects is not verified anywhere.

## The other way (used in an earlier run, tested): rename after the fill
Make `run_gen_filled_final_gds.sh` honor `PROJECT` (default `gf180mcu_ocd_chipalooza_final`): fill into a temporary file, rename the top cell with a two-line KLayout script (`top.name = $newname`), write `${PROJECT}.gds`, then hash and gzip that. Then `drc-final` works unchanged and the `PROJECT` convention holds. Patch: fixes/fix_final_top_cell.patch on branches chipalooza_artifacts and chipalooza_artifacts_run1 of tatzelbrumm/gf180mcu_ocd_chipalooza.

## Related, not fixed
`gzip -n --best` at the end of run_gen_filled_final_gds.sh has no `-f`: a rerun leaves an old `.gds.gz` in place ("already exists; not overwritten"), the new uncompressed `.gds` stays behind.
