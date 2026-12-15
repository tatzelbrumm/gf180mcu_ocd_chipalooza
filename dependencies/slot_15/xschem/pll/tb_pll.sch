v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -280 -40 -280 -20 {lab=GND}
N -280 -120 -280 -100 {lab=VDD}
N 300 -40 300 -20 {lab=GND}
N 360 -40 360 -20 {lab=GND}
N 420 -40 420 -20 {lab=GND}
N 480 -40 480 -20 {lab=GND}
N 200 -120 300 -120 {lab=out_ph270}
N 300 -120 300 -100 {lab=out_ph270}
N 200 -140 360 -140 {lab=out_ph180}
N 360 -140 360 -100 {lab=out_ph180}
N 200 -160 420 -160 {lab=out_ph90}
N 420 -160 420 -100 {lab=out_ph90}
N 200 -180 480 -180 {lab=out_ph0}
N 480 -180 480 -100 {lab=out_ph0}
N -120 -20 -120 0 {lab=GND}
N -180 -200 -100 -200 {lab=ref}
N -400 -400 -400 -360 {lab=#net1}
N -400 -400 -360 -400 {lab=#net1}
N -460 -440 -460 -360 {lab=#net2}
N -460 -440 -360 -440 {lab=#net2}
N -400 -300 -400 -280 {lab=GND}
N -460 -300 -460 -280 {lab=GND}
N -280 -420 -260 -420 {lab=ref}
N -540 -400 -540 -380 {lab=GND}
N -540 -480 -540 -460 {lab=#net3}
N -540 -480 -360 -480 {lab=#net3}
N -120 -20 -100 -20 {lab=GND}
N -120 -60 -120 -20 {lab=GND}
N -120 -160 -100 -160 {lab=GND}
N -120 -140 -100 -140 {lab=GND}
N -120 -160 -120 -140 {lab=GND}
N -120 -120 -100 -120 {lab=GND}
N -120 -140 -120 -120 {lab=GND}
N -120 -60 -100 -60 {lab=GND}
N -120 -80 -120 -60 {lab=GND}
N -120 -80 -100 -80 {lab=GND}
N -120 -120 -120 -80 {lab=GND}
N -140 -100 -100 -100 {lab=VDD}
N -140 -260 -140 -100 {lab=VDD}
N -140 -260 -100 -260 {lab=VDD}
N -140 -340 -140 -260 {lab=VDD}
N -180 -340 -180 -320 {lab=VDD}
N -180 -220 -100 -220 {lab=#net4}
N -180 -260 -180 -220 {lab=#net4}
C {devices/title.sym} -480 70 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -630 -130 0 0 {name=SIMULATION
only_toplevel=false 
value="
.ic v(x1.cp_out)=0.0
.ic v(x1.vco_ctrl)=0.0
.control
save all
tran 100p 10u
plot x1.clk_div ref x1.up_p+4 x1.dn_n+4 x1.vco_ctrl+8
.endc
.end
"}
C {devices/vsource.sym} -280 -70 0 0 {name=V1 value=3.3 savecurrent=false}
C {devices/code.sym} -490 -130 0 0 {name=TT_MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice typical
.lib sm141064.ngspice res_typical
.lib sm141064.ngspice moscap_typical
.include $PDK_ROOT/$PDK/libs.ref/gf180mcu_fd_sc_mcu9t5v0/spice/gf180mcu_fd_sc_mcu9t5v0.spice
"
spice_ignore=false}
C {gnd_loc.sym} -280 -20 0 0 {name=l3 lab=GND}
C {vdd_loc.sym} -280 -120 0 1 {name=l4 lab=VDD}
C {pll.sym} 50 -140 0 0 {name=x1}
C {devices/capa.sym} 300 -70 0 0 {name=C1
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 300 -20 0 0 {name=l6 lab=GND}
C {devices/capa.sym} 360 -70 0 0 {name=C2
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 360 -20 0 0 {name=l7 lab=GND}
C {devices/capa.sym} 420 -70 0 0 {name=C3
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 420 -20 0 0 {name=l8 lab=GND}
C {devices/capa.sym} 480 -70 0 0 {name=C4
m=1
value=50f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 480 -20 0 0 {name=l9 lab=GND}
C {devices/lab_wire.sym} 220 -120 0 1 {name=p32 sig_type=std_logic lab=out_ph270
}
C {devices/lab_wire.sym} 220 -160 0 1 {name=p33 sig_type=std_logic lab=out_ph90
}
C {devices/lab_wire.sym} 220 -140 0 1 {name=p16 sig_type=std_logic lab=out_ph180
}
C {devices/lab_wire.sym} 220 -180 0 1 {name=p17 sig_type=std_logic lab=out_ph0
}
C {gnd_loc.sym} -120 0 0 0 {name=l2 lab=GND}
C {vdd_loc.sym} -140 -340 0 1 {name=l5 lab=VDD}
C {devices/vsource.sym} -460 -330 0 1 {name=V3 value="PULSE(0 3.3 0n 0.5n 0.5n 8n 17n)" savecurrent=false}
C {devices/lab_wire.sym} -180 -200 0 1 {name=p1 sig_type=std_logic lab=ref
}
C {logic/mux2_4.sym} -320 -420 2 1 {name=x2 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__ }
C {devices/vsource.sym} -400 -330 0 0 {name=V2 value="PULSE(0 3.3 0n 0.5n 0.5n 7.5n 16n)" savecurrent=false}
C {gnd_loc.sym} -400 -280 0 0 {name=l11 lab=GND}
C {gnd_loc.sym} -460 -280 0 1 {name=l12 lab=GND}
C {devices/lab_wire.sym} -260 -420 0 1 {name=p2 sig_type=std_logic lab=ref
}
C {devices/vsource.sym} -540 -430 0 1 {name=V4 value="PULSE(0 3.3 6.5u 0.5n 0.5n 5u 10u)" savecurrent=false}
C {gnd_loc.sym} -540 -380 0 1 {name=l10 lab=GND}
C {devices/isource.sym} -180 -290 0 1 {name=I0 value=10u}
C {vdd_loc.sym} -180 -340 0 1 {name=l13 lab=VDD}
