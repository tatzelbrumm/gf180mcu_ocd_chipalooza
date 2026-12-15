v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -220 -60 -220 -40 {lab=GND}
N -220 -140 -220 -120 {lab=VDD}
N 120 -60 120 -40 {lab=GND}
N 120 -60 140 -60 {lab=GND}
N 120 -100 120 -60 {lab=GND}
N 120 -220 140 -220 {lab=GND}
N 120 -200 140 -200 {lab=GND}
N 440 -280 480 -280 {lab=pad_dp}
N 20 -60 20 -40 {lab=GND}
N 120 -140 140 -140 {lab=GND}
N 120 -120 140 -120 {lab=GND}
N 120 -100 140 -100 {lab=GND}
N 100 -160 140 -160 {lab=VDD}
N 100 -260 100 -160 {lab=VDD}
N 100 -260 140 -260 {lab=VDD}
N 100 -340 140 -340 {lab=VDD}
N 100 -360 100 -340 {lab=VDD}
N 100 -320 140 -320 {lab=VDD}
N 100 -340 100 -320 {lab=VDD}
N 100 -320 100 -260 {lab=VDD}
N 120 -480 120 -460 {lab=GND}
N 120 -480 140 -480 {lab=GND}
N 120 -520 120 -480 {lab=GND}
N 120 -640 140 -640 {lab=GND}
N 120 -620 140 -620 {lab=GND}
N 440 -700 480 -700 {lab=pad_dm}
N 120 -560 140 -560 {lab=GND}
N 120 -540 140 -540 {lab=GND}
N 120 -520 140 -520 {lab=GND}
N 100 -580 140 -580 {lab=VDD}
N 100 -680 100 -580 {lab=VDD}
N 100 -680 140 -680 {lab=VDD}
N 100 -760 140 -760 {lab=VDD}
N 100 -780 100 -760 {lab=VDD}
N 100 -740 140 -740 {lab=VDD}
N 100 -760 100 -740 {lab=VDD}
N 100 -740 100 -680 {lab=VDD}
N 20 -280 20 -120 {lab=in_dp}
N 20 -280 140 -280 {lab=in_dp}
N 20 -480 20 -460 {lab=GND}
N 20 -700 20 -540 {lab=in_dm}
N 20 -700 140 -700 {lab=in_dm}
N 480 -60 480 -40 {lab=GND}
N 480 -280 480 -120 {lab=pad_dp}
N 480 -480 480 -460 {lab=GND}
N 480 -700 480 -540 {lab=pad_dm}
N 120 -220 120 -200 {lab=GND}
N 120 -200 120 -140 {lab=GND}
N 120 -140 120 -120 {lab=GND}
N 120 -120 120 -100 {lab=GND}
N 120 -640 120 -620 {lab=GND}
N 120 -620 120 -560 {lab=GND}
N 120 -560 120 -540 {lab=GND}
N 120 -540 120 -520 {lab=GND}
C {devices/title.sym} -430 60 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -540 -150 0 0 {name=SIMULATION
only_toplevel=false 
value="
.control
save all

* Run transient sim
tran 10p 50n

* Measure crossing point (between 1.3V and 2.0V)
meas tran v_cross find v(pad_dm) when v(pad_dm)=v(pad_dp)

* Rise and Fall time (between 4ns and 20ns and matched within +-20%)
meas tran t_rise TRIG v(pad_dp) VAL=0.33 RISE=1 TARG v(pad_dp) VAL=2.97 RISE=1
meas tran t_fall TRIG v(pad_dm) VAL=2.97 FALL=1 TARG v(pad_dm) VAL=0.33 FALL=1

* Delay from control to output
meas tran t_dly_rise TRIG v(in_dp) VAL=1.65 RISE=1 TARG v(pad_dp) VAL=1.65 RISE=1
meas tran t_dly_fall TRIG v(in_dm) VAL=1.65 FALL=1 TARG v(pad_dm) VAL=1.65 FALL=1

.endc
.end
"}
C {devices/code.sym} -400 -150 0 0 {name=MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice typical
.lib sm141064.ngspice res_typical
.lib sm141064.ngspice diode_typical
"
spice_ignore=false}
C {devices/vsource.sym} -220 -90 0 1 {name=V1 value=3.3 savecurrent=true}
C {fstx/fstx_top.sym} 290 -210 0 0 {name=x1}
C {vdd_loc.sym} -220 -140 0 0 {name=l2 lab=VDD}
C {gnd_loc.sym} -220 -40 0 0 {name=l3 lab=GND}
C {gnd_loc.sym} 120 -40 0 1 {name=l4 lab=GND}
C {vdd_loc.sym} 100 -360 0 0 {name=l5 lab=VDD}
C {devices/lab_wire.sym} 480 -280 0 1 {name=p1 sig_type=std_logic lab=pad_dp}
C {devices/vsource.sym} 20 -90 0 1 {name=Vp value="PULSE(0 3.3 10n 0.5n 0.5n 82.5n 166n)" savecurrent=false}
C {gnd_loc.sym} 20 -40 0 0 {name=l8 lab=GND}
C {fstx/fstx_top.sym} 290 -630 0 0 {name=x2}
C {gnd_loc.sym} 120 -460 0 1 {name=l6 lab=GND}
C {vdd_loc.sym} 100 -780 0 0 {name=l7 lab=VDD}
C {devices/lab_wire.sym} 480 -700 0 1 {name=p2 sig_type=std_logic lab=pad_dm}
C {devices/vsource.sym} 20 -510 0 1 {name=Vm value="PULSE(3.3 0 10n 0.5n 0.5n 82.5n 166n)" savecurrent=false}
C {gnd_loc.sym} 20 -460 0 0 {name=l9 lab=GND}
C {devices/capa.sym} 480 -90 0 0 {name=C1
m=1
value=50p
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 480 -40 0 0 {name=l10 lab=GND}
C {devices/capa.sym} 480 -510 0 0 {name=C2
m=1
value=50p
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 480 -460 0 0 {name=l11 lab=GND}
C {devices/lab_wire.sym} 20 -700 0 0 {name=p3 sig_type=std_logic lab=in_dm}
C {devices/lab_wire.sym} 20 -280 0 0 {name=p4 sig_type=std_logic lab=in_dp}
