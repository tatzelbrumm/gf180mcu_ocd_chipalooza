#!/bin/bash
# Usage: run_drc_klayout.sh <cellname>
# where <cellname> is the name of the top-level cell to extract.
#echo ${PDK_ROOT:=~/.ciel} > /dev/null
#echo ${PDK:=gf180mcuD} > /dev/null
klayout -b -zz -r ${PDK_ROOT}/${PDK}/libs.tech/klayout/tech/drc/gf180mcu.drc \
	-rd input=./klayout/gf180mcu_tjd_ip__rofncppll.gds \
	-rd report=$1.lyrdb \
	-rd feol=True \
	-rd beol=True \
	-rd conn_drc=True \
	-rd wedge=True \
	-rd run_mode=deep \
	-rd thr=16 \
	-rd topcell=$1
echo "Done!"
exit 0 
