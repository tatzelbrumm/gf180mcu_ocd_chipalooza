v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -240 -40 -240 -20 {lab=GND}
N -240 -120 -240 -100 {lab=VDD}
N 60 -240 60 -220 {lab=GND}
N 60 -240 80 -240 {lab=GND}
N 60 -480 60 -460 {lab=VDD}
N 60 -460 80 -460 {lab=VDD}
N 0 -440 80 -440 {lab=ref}
N 0 -460 0 -440 {lab=ref}
N 0 -540 0 -520 {lab=VDD}
N 0 -300 80 -300 {lab=trim0}
N 0 -280 80 -280 {lab=trim1}
N 0 -260 80 -260 {lab=ena_n}
N 400 -260 400 -240 {lab=GND}
N 380 -350 400 -350 {lab=#net1}
N 400 -350 400 -320 {lab=#net1}
N -480 -440 -400 -440 {lab=up}
N -480 -320 -400 -320 {lab=dn}
N -140 -40 -140 -20 {lab=GND}
N -140 -120 -140 -100 {lab=trim0}
N -60 -40 -60 -20 {lab=GND}
N -60 -120 -60 -100 {lab=trim1}
N 20 -40 20 -20 {lab=GND}
N 20 -120 20 -100 {lab=ena_n}
N 260 -40 260 -20 {lab=GND}
N 260 -120 260 -100 {lab=up}
N 340 -40 340 -20 {lab=GND}
N 340 -120 340 -100 {lab=dn}
N -100 -320 -80 -320 {lab=dn_p}
N -80 -320 -40 -360 {lab=dn_p}
N -40 -360 80 -360 {lab=dn_p}
N -100 -300 -70 -300 {lab=dn_n}
N -70 -300 -30 -340 {lab=dn_n}
N -30 -340 80 -340 {lab=dn_n}
N -40 -380 80 -380 {lab=up_n}
N -80 -420 -40 -380 {lab=up_n}
N -100 -420 -80 -420 {lab=up_n}
N -30 -400 80 -400 {lab=up_p}
N -70 -440 -30 -400 {lab=up_p}
N -100 -440 -70 -440 {lab=up_p}
N -420 -260 -420 -240 {lab=GND}
N -420 -420 -400 -420 {lab=GND}
N -420 -400 -400 -400 {lab=GND}
N -420 -380 -400 -380 {lab=GND}
N -420 -300 -400 -300 {lab=GND}
N -420 -280 -400 -280 {lab=GND}
N -420 -260 -400 -260 {lab=GND}
N -440 -340 -400 -340 {lab=VDD}
N -440 -460 -440 -340 {lab=VDD}
N -440 -460 -400 -460 {lab=VDD}
N -420 -420 -420 -400 {lab=GND}
N -420 -400 -420 -380 {lab=GND}
N -420 -380 -420 -300 {lab=GND}
N -420 -300 -420 -280 {lab=GND}
N -420 -280 -420 -260 {lab=GND}
N -440 -480 -440 -460 {lab=VDD}
C {devices/title.sym} -440 70 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -590 -130 0 0 {name=SIMULATION
only_toplevel=false 
value="
.control
* Save everything
save all

* Run transient sim (enough for 3 pulses)
tran 1p 67.5n

* Plot integrated charge
plot integ(i(vout))

.endc


.end
"}
C {devices/vsource.sym} -240 -70 0 0 {name=V1 value=3.3 savecurrent=false}
C {devices/code.sym} -450 -130 0 0 {name=TT_MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice typical
.include $PDK_ROOT/$PDK/libs.ref/gf180mcu_fd_sc_mcu9t5v0/spice/gf180mcu_fd_sc_mcu9t5v0.spice
"
spice_ignore=false}
C {gnd_loc.sym} -240 -20 0 0 {name=l3 lab=GND}
C {vdd_loc.sym} -240 -120 0 1 {name=l4 lab=VDD}
C {pll_cp.sym} 230 -350 0 0 {name=x1}
C {gnd_loc.sym} 60 -220 0 0 {name=l2 lab=GND}
C {vdd_loc.sym} 60 -480 0 1 {name=l5 lab=VDD}
C {devices/isource.sym} 0 -490 0 1 {name=I0 value=10u}
C {vdd_loc.sym} 0 -540 0 1 {name=l6 lab=VDD}
C {devices/lab_wire.sym} 0 -300 0 1 {name=p1 sig_type=std_logic lab=trim0}
C {devices/lab_wire.sym} 0 -280 0 1 {name=p2 sig_type=std_logic lab=trim1}
C {devices/lab_wire.sym} 0 -260 0 1 {name=p3 sig_type=std_logic lab=ena_n}
C {devices/vsource.sym} 400 -290 0 0 {name=Vout value=1.5 savecurrent=true}
C {gnd_loc.sym} 400 -240 0 0 {name=l7 lab=GND}
C {devices/lab_wire.sym} 0 -380 0 1 {name=p4 sig_type=std_logic lab=up_n}
C {devices/lab_wire.sym} -480 -320 0 1 {name=p5 sig_type=std_logic lab=dn}
C {devices/vsource.sym} -140 -70 0 0 {name=Vtrim0 value=3.3 savecurrent=false}
C {gnd_loc.sym} -140 -20 0 0 {name=l8 lab=GND}
C {devices/lab_wire.sym} -140 -120 0 1 {name=p6 sig_type=std_logic lab=trim0}
C {devices/vsource.sym} -60 -70 0 0 {name=Vtrim1 value=0 savecurrent=false}
C {gnd_loc.sym} -60 -20 0 0 {name=l9 lab=GND}
C {devices/lab_wire.sym} -60 -120 0 1 {name=p7 sig_type=std_logic lab=trim1}
C {devices/vsource.sym} 20 -70 0 0 {name=Vena value=0 savecurrent=false}
C {gnd_loc.sym} 20 -20 0 0 {name=l10 lab=GND}
C {devices/lab_wire.sym} 20 -120 0 1 {name=p8 sig_type=std_logic lab=ena_n}
C {devices/vsource.sym} 260 -70 0 1 {name=Vu value="PULSE(0 3.3 10n 0.1n 0.1n 4.9n 20n)" savecurrent=false}
C {gnd_loc.sym} 260 -20 0 0 {name=l11 lab=GND}
C {devices/lab_wire.sym} 260 -120 0 1 {name=p9 sig_type=std_logic lab=up}
C {devices/vsource.sym} 340 -70 0 0 {name=Vd value="PULSE(0 3.3 20n 0.1n 0.1n 4.9n 20n)" savecurrent=false}
C {gnd_loc.sym} 340 -20 0 0 {name=l12 lab=GND}
C {devices/lab_wire.sym} 340 -120 0 1 {name=p10 sig_type=std_logic lab=dn}
C {devices/lab_wire.sym} 0 -440 2 0 {name=p11 sig_type=std_logic lab=ref}
C {pll/pll_pfd_out.sym} -250 -420 0 0 {name=x2}
C {pll/pll_pfd_out.sym} -250 -300 0 0 {name=x3}
C {devices/lab_wire.sym} 0 -400 0 1 {name=p12 sig_type=std_logic lab=up_p}
C {devices/lab_wire.sym} 0 -340 0 1 {name=p13 sig_type=std_logic lab=dn_n}
C {devices/lab_wire.sym} 0 -360 0 1 {name=p14 sig_type=std_logic lab=dn_p}
C {devices/lab_wire.sym} -480 -440 0 1 {name=p15 sig_type=std_logic lab=up}
C {gnd_loc.sym} -420 -240 0 0 {name=l13 lab=GND}
C {vdd_loc.sym} -440 -480 0 1 {name=l14 lab=VDD}
