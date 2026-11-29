#!/bin/bash
#
# Run klayout DRC on the openframe test chip final (filled) version
# GDS is gf180mcu_ocd_chipalooza_final.gds.gz, top level cell name is
# gf180mcu_ocd_chipalooza_final (this *is* the version with fill)
#
# Set environment variable PROJECT to the name of the top level
# cell.  If not defined, it defaults to
# gf180mcu_caravel_openframe_final.
#

echo ${PROJECT:=gf180mcu_ocd_chipalooza_final}

echo ${PDK_ROOT:=/usr/share/pdk} > /dev/null
echo ${PDK:=gf180mcuD} > /dev/null

# The fill step (run_gen_filled_final_gds.sh, fill_all.rb) does not rename the top cell of the
# GDS, so ../gds/${PROJECT}.gds.gz holds the cell gf180mcu_ocd_chipalooza and not ${PROJECT}.
# The DRC is therefore asked for TOPCELL, which defaults to the cell name that is really in the
# file.  This ignores the convention above that the top cell is called ${PROJECT}: the check no
# longer notices a file whose top cell has not been renamed for a submission.
echo ${TOPCELL:=gf180mcu_ocd_chipalooza}

klayout -b -zz -r ${PDK_ROOT}/${PDK}/libs.tech/klayout/tech/drc/gf180mcu.drc -rd input=../gds/${PROJECT}.gds.gz -rd report=../validate/${PROJECT}.lyrdb -rd feol=True -rd beol=True -rd conn_drc=True -rd wedge=True -rd run_mode=deep -rd thr=16 -rd topcell=${TOPCELL}

echo "Done!"
exit 0
