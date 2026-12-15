#!/bin/bash
# Usage: run_lvs.sh <gds_filename> <cellname> <xschem_filename> 
# where <filename> is a GDS layout file and <cellname> is the name of the top-level cell to extract.
#echo ${PDK_ROOT:=~/.ciel} > /dev/null
#echo ${PDK:=gf180mcuD} > /dev/null
#magic -dnull -noconsole -rcfile ${PDK_ROOT}/${PDK}/libs.tech/magic/${PDK}.magicrc > magic.log << EOF

# Generate extracted netlist from Magic VLSI
magic -dnull -noconsole -rcfile ${PDK_ROOT}/${PDK}/libs.tech/magic/${PDK}.magicrc > magic.lvs.log << EOF
drc off
locking disable
crashbackups stop
gds read ./klayout/gf180mcu_tjd_ip__rofncppll.gds
load $1 
select top cell
extract path extfiles
extract all
ext2spice lvs
ext2spice -o $1.layout.spice -p extfiles
quit -noprompt
EOF
rm -r extfiles

# Generate netlist from Xschem
pushd ./xschem
xschem -n -b -o ../ -N "$1.sch.spice"  -x -q "./$1.sch"
popd >> /dev/null

# Uncomment the '.subckt'/'.ends' declarations in the xschem netlist for LVS.
sed -i -e 's/^\*\*\.subckt/.subckt/' -e 's/^\*\*\.ends/.ends/' "$1.sch.spice"

# Edit bus pins to remove commas, e.g. "x[0],x[1],x[2]" -> "x[0] x[1] x[2]"
#sed -i -E '/^\.subckt/ s/,/ /g' $1.sch.spice

# Handles subcircuits with large pin lists that go to next line using '+'.
awk '
/^(\*\*)?\.subckt/ { sub(/^\*\*/, ""); gsub(/,/, " "); insub=1; print; next }
insub && /^\*?\+/ { sub(/^\*/, ""); gsub(/,/, " "); print; next }
/^\*\*\.ends/ { sub(/^\*\*/, "") }
{ insub=0; print }
' $1.sch.spice > $1.sch.tmp && mv $1.sch.tmp $1.sch.spice

# Use Netgen to run LVS and report errors.
netgen -batch lvs "$1.layout.spice $1" "$1.sch.spice $1" ${PDK_ROOT}/${PDK}/libs.tech/netgen/gf180mcuD_setup.tcl

echo "Done!"
exit 0 
