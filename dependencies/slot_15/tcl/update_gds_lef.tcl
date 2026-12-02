#
# Updates final GDS/LEF
#

# Load cell
set project [lindex $argv $argc-1]
load $project

# GDS
gds write ../final/gds/$project.gds

# LEF
lef write ../final/lef/$project.lef -pinonly -hide

# Done
quit -noprompt
