PROJECT_NAME ?= slot_15

MAGIC_RC ?= $(PDK_ROOT)/$(PDK)/libs.tech/magic/$(PDK).magicrc
TCL_BASE = $(dir $(lastword $(MAKEFILE_LIST)))/../tcl

SPICE_SRC=\
	../xschem/fstx/simulation/fstx_test.spice \
	../xschem/misc/simulation/asw_5v0.spice \
	../xschem/pll/simulation/pll.spice \
	../xschem/pll/simulation/clk_div8.spice \
	../xschem/buf/simulation/testbuffer.spice \
	$(NULL)

%.lvs.spice: %.mag
	magic -rcfile $(MAGIC_RC) -noconsole -dnull $(TCL_BASE)/magic_extract_lvs.tcl $*

%.pex.spice: %.mag
	magic -rcfile $(MAGIC_RC) -noconsole -dnull $(TCL_BASE)/magic_extract_pex.tcl $*

../xschem/simulation/%.spice: ../xschem/%.sch
	xschem --no_x --rcfile ../xschem/xschemrc --script $(TCL_BASE)/xschem_netlist.tcl $<

../xschem/fstx/simulation/%.spice: ../xschem/fstx/%.sch
	xschem --no_x --rcfile ../xschem/xschemrc --script $(TCL_BASE)/xschem_netlist.tcl $<

../xschem/misc/simulation/%.spice: ../xschem/misc/%.sch
	xschem --no_x --rcfile ../xschem/xschemrc --script $(TCL_BASE)/xschem_netlist.tcl $<

../xschem/pll/simulation/%.spice: ../xschem/pll/%.sch
	xschem --no_x --rcfile ../xschem/xschemrc --script $(TCL_BASE)/xschem_netlist.tcl $<

../xschem/buf/simulation/%.spice: ../xschem/buf/%.sch
	xschem --no_x --rcfile ../xschem/xschemrc --script $(TCL_BASE)/xschem_netlist.tcl $<

lvs.report: $(PROJECT_NAME).lvs.spice $(SPICE_SRC) ../verilog/$(PROJECT_NAME).v
	netgen -batch eval "set project $(PROJECT_NAME) ; source $(TCL_BASE)/lvs.tcl"

lvs: lvs.report
	@propOk=1; match=0; port=1; \
    if grep -q "match uniquely" lvs.report; then \
        match=1; \
    fi; \
    if grep -q "Property errors were found" lvs.report; then \
        propOk=0; \
    fi; \
    if grep -q "failed pin matching" lvs.report; then \
        match=0; \
    fi; \
    if grep -q "Final result: Netlists do not match" lvs.report; then \
        match=0; \
    fi; \
    if grep -q "port errors" lvs.report; then \
        port=0; \
    fi; \
    if grep -q "Final result: Circuits match uniquely\." lvs.report; then \
        match=1; \
    fi; \
	if [ $$match -eq 1 ] && [ $$propOk -eq 1 ] && [ $$port -eq 1 ]; then \
        echo "LVS OK"; \
	    exit 0; \
    else \
        echo "LVS FAIL: match=$$match properties=$$propOk port=$$port"; \
	    exit 1; \
    fi

../final/gds/$(PROJECT_NAME).gds ../final/lef/$(PROJECT_NAME).lef: $(PROJECT_NAME).mag
	mkdir -p ../final/gds ../final/lef
	magic -rcfile $(MAGIC_RC) -noconsole -dnull $(TCL_BASE)/update_gds_lef.tcl $(PROJECT_NAME)

update_gds: ../final/gds/$(PROJECT_NAME).gds ../final/lef/$(PROJECT_NAME).lef

drc:
	magic -rcfile $(MAGIC_RC) -noconsole -dnull $(TCL_BASE)/magic_drc.tcl $(PROJECT_NAME)

drc_gds: ../final/gds/$(PROJECT_NAME).gds
	klayout -b -r $(PDK_ROOT)/$(PDK)/libs.tech/klayout/tech/drc/gf180mcu.drc -rd input=$< -rd decks=all,-density -rd report=drc_results.lyrdb

clean:
	rm -Rf ext
	rm -f lvs.report *.nodes *.spice *.sim
	rm -f ../final/gds/drc_results.lyrdb drc_results.lyrdb
	rm -f $(SPICE_SRC)

.PHONY: lvs drc drc_gds update_gds clean
