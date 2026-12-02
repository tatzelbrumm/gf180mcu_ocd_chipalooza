R=/var/tmp/run8; S=$R/tools/step.sh
$S submodules git submodule update --init
for st in setup projects setup-custom check clean-config config padframe wrappers symbols gds-slots user-id projects-gds gds-prefill gds-final; do $S $st make $st; done
echo CHAIN_DONE $(date -u +%T) > $R/logs/chain.done
