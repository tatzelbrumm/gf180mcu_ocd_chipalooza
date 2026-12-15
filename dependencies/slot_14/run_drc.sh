#!/bin/bash
# Usage: run_extract.sh <cellname>
# where <filename> is a GDS layout file and <cellname> is the name of the top-level cell to extract.
#echo ${PDK_ROOT:=~/.ciel} > /dev/null
#echo ${PDK:=gf180mcuD} > /dev/null
#magic -dnull -noconsole -rcfile ${PDK_ROOT}/${PDK}/libs.tech/magic/${PDK}.magicrc > magic.log << EOF
magic -noconsole -dnull -rcfile ${PDK_ROOT}/${PDK}/libs.tech/magic/${PDK}.magicrc > magic.drc.log << EOF
puts "Running this script!"
crashbackups stop
gds read ./klayout/gf180mcu_tjd_ip__rofncppll.gds
load $1

drc catchup
select top cell

set drc_count [drc listall count total]
puts "\$drc_count errors"

set report_file [open "drc.out" "w"]
puts \$report_file "=== MAGIC VLSI DRC REPORT ==="
puts \$report_file [drc listall why]
puts \$report_file [drc listall count total]
puts \$report_file [drc listall count]
puts \$report_file "DRC finished with \$drc_count errors."
close \$report_file
quit -noprompt
EOF
cat drc.out
echo "Done!"
exit 0 
