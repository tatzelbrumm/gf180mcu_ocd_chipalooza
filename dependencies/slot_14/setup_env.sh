#!/bin/bash
export PDK=gf180mcuD
export PDK_ROOT=$PDK_ROOT
export PROJ_ROOT=${PWD}

alias drc='${PROJ_ROOT}/run_drc.sh'
alias kdrc='${PROJ_ROOT}/run_drc_klayout.sh'
alias lvs='${PROJ_ROOT}/run_lvs.sh'
