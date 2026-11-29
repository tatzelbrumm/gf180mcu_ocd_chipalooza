v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -380 -40 -380 -20 {lab=GND}
N -380 -120 -380 -100 {lab=VDD}
N 60 -300 80 -300 {lab=VDD}
N 60 -320 60 -300 {lab=VDD}
N 60 -140 80 -140 {lab=GND}
N 60 -140 60 -120 {lab=GND}
N 460 -80 460 -60 {lab=GND}
N 520 -80 520 -60 {lab=GND}
N -220 -260 -220 -210 {lab=clk_ref}
N -160 -240 -160 -140 {lab=clk_fb}
N 580 -80 580 -60 {lab=GND}
N 640 -80 640 -60 {lab=GND}
N 380 -200 460 -200 {lab=dn_n}
N 460 -200 460 -140 {lab=dn_n}
N 380 -220 520 -220 {lab=dn_p}
N 520 -220 520 -140 {lab=dn_p}
N 380 -260 580 -260 {lab=up_n}
N 580 -260 580 -140 {lab=up_n}
N 380 -280 640 -280 {lab=up_p}
N 640 -280 640 -140 {lab=up_p}
N 380 -160 420 -160 {lab=lock}
N 60 -160 60 -140 {lab=GND}
N 60 -200 80 -200 {lab=GND}
N 60 -180 80 -180 {lab=GND}
N 60 -200 60 -180 {lab=GND}
N 60 -160 80 -160 {lab=GND}
N 60 -180 60 -160 {lab=GND}
N -220 -150 -220 -20 {lab=GND}
N -160 -80 -160 -20 {lab=GND}
N -160 -240 80 -240 {lab=clk_fb}
N -220 -260 80 -260 {lab=clk_ref}
C {devices/title.sym} -440 70 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -690 -130 0 0 {name=SIMULATION
only_toplevel=false 
value="
.control
  tran 10p 1u

.endc
.end
"}
C {devices/vsource.sym} -380 -70 0 0 {name=V1 value=3.3 savecurrent=false}
C {devices/code.sym} -550 -130 0 0 {name=TT_MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice typical
.include $PDK_ROOT/$PDK/libs.ref/gf180mcu_fd_sc_mcu9t5v0/spice/gf180mcu_fd_sc_mcu9t5v0.spice
"
spice_ignore=false}
C {vdd_loc.sym} -380 -120 0 0 {name=l2 lab=VDD}
C {gnd_loc.sym} -380 -20 0 0 {name=l3 lab=GND}
C {devices/vsource.sym} -220 -180 0 0 {name=V2 value="PULSE(0 3.3 0 0.1n 0.1n 8.2n 16.6n)" savecurrent=false}
C {gnd_loc.sym} -160 -20 0 0 {name=l30 lab=GND}
C {gnd_loc.sym} 60 -120 0 0 {name=l4 lab=GND}
C {vdd_loc.sym} 60 -320 0 0 {name=l5 lab=VDD}
C {devices/capa.sym} 460 -110 0 0 {name=C1
m=1
value=25f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 460 -60 0 0 {name=l6 lab=GND}
C {devices/capa.sym} 520 -110 0 0 {name=C2
m=1
value=25f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 520 -60 0 0 {name=l7 lab=GND}
C {gnd_loc.sym} -220 -20 0 0 {name=l8 lab=GND}
C {devices/vsource.sym} -160 -110 0 0 {name=V3 value="PULSE(0 3.3 20n 0.1n 0.1n 7.9n 16n)" savecurrent=false}
C {devices/lab_wire.sym} -220 -260 0 1 {name=p1 sig_type=std_logic lab=clk_ref
}
C {devices/lab_wire.sym} -160 -240 0 1 {name=p2 sig_type=std_logic lab=clk_fb
}
C {pll/pll_pfd.sym} 230 -220 0 0 {name=x2}
C {devices/capa.sym} 580 -110 0 0 {name=C3
m=1
value=25f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 580 -60 0 0 {name=l10 lab=GND}
C {devices/capa.sym} 640 -110 0 0 {name=C4
m=1
value=25f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 640 -60 0 0 {name=l11 lab=GND}
C {devices/lab_wire.sym} 400 -160 0 1 {name=p4 sig_type=std_logic lab=lock}
C {devices/lab_wire.sym} 400 -200 0 1 {name=p5 sig_type=std_logic lab=dn_n}
C {devices/lab_wire.sym} 400 -220 0 1 {name=p6 sig_type=std_logic lab=dn_p}
C {devices/lab_wire.sym} 400 -260 0 1 {name=p7 sig_type=std_logic lab=up_n}
C {devices/lab_wire.sym} 400 -280 0 1 {name=p8 sig_type=std_logic lab=up_p}
