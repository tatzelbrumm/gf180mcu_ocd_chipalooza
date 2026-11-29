v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -80 -40 -80 -20 {lab=GND}
N -80 -40 -80 -20 {lab=GND}
N 40 -450 120 -450 {lab=flt_out}
N -80 -120 -80 -100 {lab=VDD}
N -420 -320 -420 -300 {lab=GND}
N -280 -390 -280 -300 {lab=GND}
N -280 -390 -260 -390 {lab=GND}
N -420 -450 -420 -380 {lab=#net1}
N -420 -450 -400 -450 {lab=#net1}
N -320 -560 -320 -540 {lab=GND}
N -320 -480 -320 -450 {lab=flt_in}
N 80 -40 80 -20 {lab=GND}
N 80 -140 80 -120 {lab=pll_out_v}
N 20 -150 20 -130 {lab=GND}
N 20 -150 40 -150 {lab=GND}
N -20 -190 40 -190 {lab=flt_out}
N 80 -120 80 -100 {lab=pll_out_v}
N 80 -120 140 -120 {lab=pll_out_v}
N 80 -220 80 -200 {lab=VDD}
N -320 -450 -260 -450 {lab=flt_in}
N -340 -450 -320 -450 {lab=flt_in}
N 100 -430 120 -430 {lab=GND}
N 100 -430 100 -410 {lab=GND}
N 100 -490 120 -490 {lab=#net2}
N 100 -520 100 -490 {lab=#net2}
N 100 -600 100 -580 {lab=VDD}
N 60 -600 60 -580 {lab=VDD}
N 60 -470 120 -470 {lab=#net3}
N 60 -520 60 -470 {lab=#net3}
N 260 -40 260 -20 {lab=GND}
N 260 -140 260 -120 {lab=pll_out_i}
N 260 -120 260 -100 {lab=pll_out_i}
N 260 -120 320 -120 {lab=pll_out_i}
N 260 -220 260 -200 {lab=VDD}
C {devices/title.sym} -430 60 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -430 -130 0 0 {name=SIMULATION
only_toplevel=false 
value="
.control
* Switch to degrees
set units=d

* Save everything
save all

* Run AC simulation around OP
ac dec 100 1k 1G

* Measure crossover frequency and phase margin
meas ac f_c_v when vdb(pll_out_v)=0
meas ac phase_v find vp(pll_out_v) at=f_c_v
let pm_v = 180 + phase_v
print pm_v

meas ac f_c_i when vdb(pll_out_i)=0
meas ac phase_i find vp(pll_out_i) at=f_c_i
let pm_i = 180 + phase_i
print pm_i

* Plots
plot vdb(pll_out_v) vdb(pll_out_i)
plot cph(pll_out_v) cph(pll_out_i)

.endc


.end
"}
C {devices/vsource.sym} -80 -70 0 0 {name=V1 value=3.3 savecurrent=false}
C {devices/code.sym} -290 -130 0 0 {name=TT_MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice typical
.lib sm141064.ngspice res_typical
.lib sm141064.ngspice moscap_typical
"
spice_ignore=false}
C {gnd_loc.sym} -80 -20 0 0 {name=l3 lab=GND}
C {pll/pll_filter.sym} -110 -420 0 0 {name=x1}
C {gnd_loc.sym} -420 -300 0 0 {name=l2 lab=GND}
C {vdd_loc.sym} 100 -600 0 1 {name=l17 lab=VDD}
C {gnd_loc.sym} 100 -410 0 1 {name=l18 lab=GND}
C {devices/lab_wire.sym} 60 -450 0 1 {name=p15 sig_type=std_logic lab=flt_out}
C {vdd_loc.sym} -80 -120 0 1 {name=l4 lab=VDD}
C {devices/vsource.sym} -420 -350 0 0 {name=V2 value=1.475 savecurrent=false}
C {gnd_loc.sym} -280 -300 0 0 {name=l5 lab=GND}
C {devices/isource.sym} -320 -510 0 0 {name=I0 value="0 DC 0 AC \{Icp\}"}
C {gnd_loc.sym} -320 -560 2 0 {name=l6 lab=GND}
C {devices/res.sym} -370 -450 1 0 {name=R1
value=1G
footprint=1206
device=resistor
m=1}
C {devices/vccs.sym} 80 -170 0 0 {name=G1 value=\{Gain_V\}}
C {devices/capa.sym} 80 -70 0 0 {name=C1
m=1
value=1
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 80 -20 0 0 {name=l7 lab=GND}
C {gnd_loc.sym} 20 -130 0 0 {name=l8 lab=GND}
C {devices/lab_wire.sym} -20 -190 0 1 {name=p1 sig_type=std_logic lab=flt_out}
C {vdd_loc.sym} 80 -220 0 1 {name=l10 lab=VDD}
C {devices/lab_wire.sym} 140 -120 0 1 {name=p3 sig_type=std_logic lab=pll_out_v}
C {devices/lab_wire.sym} -320 -450 0 1 {name=p2 sig_type=std_logic lab=flt_in}
C {pll/vco_ctrl.sym} 270 -460 0 0 {name=x2}
C {devices/code_shown.sym} 400 -220 0 0 {name=s1 only_toplevel=false value="
.param Icp=10u
.param N=4
.param Kvco_V=177Meg
.param Kvco_I=2.024e+12
.param Gain_V=Kvco_V/N
.param Gain_I=Kvco_I/N
"}
C {devices/ammeter.sym} 100 -550 0 0 {name=Vmeas savecurrent=true spice_ignore=0}
C {devices/isource.sym} 60 -550 0 1 {name=I1 value=10u}
C {vdd_loc.sym} 60 -600 0 1 {name=l11 lab=VDD}
C {devices/capa.sym} 260 -70 0 0 {name=C2
m=1
value=1
footprint=1206
device="ceramic capacitor"}
C {gnd_loc.sym} 260 -20 0 0 {name=l12 lab=GND}
C {vdd_loc.sym} 260 -220 0 1 {name=l14 lab=VDD}
C {devices/lab_wire.sym} 320 -120 0 1 {name=p4 sig_type=std_logic lab=pll_out_i}
C {devices/cccs.sym} 260 -170 0 0 {name=F1 vnam=vmeas value=\{Gain_I\}}
