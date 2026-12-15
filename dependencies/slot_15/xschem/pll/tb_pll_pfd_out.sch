v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -340 -40 -340 -20 {lab=GND}
N -340 -120 -340 -100 {lab=VDD}
N 40 -320 60 -320 {lab=VDD}
N 40 -340 40 -320 {lab=VDD}
N 40 -240 60 -240 {lab=GND}
N 40 -240 40 -220 {lab=GND}
N 460 -160 460 -140 {lab=GND}
N 520 -160 520 -140 {lab=GND}
N 360 -280 460 -280 {lab=out_n}
N 460 -280 460 -220 {lab=out_n}
N 360 -300 520 -300 {lab=out_p}
N 520 -300 520 -220 {lab=out_p}
N -260 -300 60 -300 {lab=in}
N -260 -300 -260 -250 {lab=in}
N -200 -280 -200 -180 {lab=disable}
N -200 -280 60 -280 {lab=disable}
N -140 -260 -140 -120 {lab=force}
N -140 -260 60 -260 {lab=force}
N -140 -60 -140 -20 {lab=GND}
N -200 -120 -200 -20 {lab=GND}
N -260 -190 -260 -20 {lab=GND}
C {devices/title.sym} -480 70 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -650 -130 0 0 {name=SIMULATION
only_toplevel=false 
value="
.control
  tran 10p 100n
  plot in disable force out_p+4 out_n+4
.endc
.end
"}
C {devices/vsource.sym} -340 -70 0 0 {name=V1 value=3.3 savecurrent=false}
C {devices/code.sym} -510 -130 0 0 {name=TT_MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice typical
"
spice_ignore=false}
C {vdd_loc.sym} -340 -120 0 0 {name=l2 lab=VDD}
C {gnd_loc.sym} -340 -20 0 0 {name=l3 lab=GND}
C {devices/vsource.sym} -260 -220 0 0 {name=V2 value="PULSE(0 3.3 50n 0.1n 0.1n 9.9n 30n)" savecurrent=false}
C {gnd_loc.sym} -200 -20 0 0 {name=l30 lab=GND}
C {devices/lab_wire.sym} 360 -280 0 1 {name=p33 sig_type=std_logic lab=out_n
}
C {devices/lab_wire.sym} 360 -300 0 1 {name=p17 sig_type=std_logic lab=out_p
}
C {gnd_loc.sym} 40 -220 0 0 {name=l4 lab=GND}
C {vdd_loc.sym} 40 -340 0 0 {name=l5 lab=VDD}
C {devices/capa.sym} 460 -190 0 0 {name=C1
m=1
value=25f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 460 -140 0 0 {name=l6 lab=GND}
C {devices/capa.sym} 520 -190 0 0 {name=C2
m=1
value=25f
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 520 -140 0 0 {name=l7 lab=GND}
C {pll/pll_pfd_out.sym} 210 -280 0 0 {name=x1}
C {gnd_loc.sym} -260 -20 0 0 {name=l8 lab=GND}
C {devices/vsource.sym} -200 -150 0 0 {name=V3 value="PULSE(0 3.3 55n 0.1n 0.1n 9.9n 20n)" savecurrent=false}
C {devices/vsource.sym} -140 -90 0 0 {name=V4 value="PULSE(0 3.3 10n 0.1n 0.1n 9.9n 200n)" savecurrent=false}
C {gnd_loc.sym} -140 -20 0 0 {name=l9 lab=GND}
C {devices/lab_wire.sym} -260 -300 0 1 {name=p1 sig_type=std_logic lab=in
}
C {devices/lab_wire.sym} -200 -280 0 1 {name=p2 sig_type=std_logic lab=disable
}
C {devices/lab_wire.sym} -140 -260 0 1 {name=p3 sig_type=std_logic lab=force
}
