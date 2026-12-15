v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -200 -60 -200 -40 {lab=GND}
N -200 -140 -200 -120 {lab=VDD}
N 140 -60 140 -40 {lab=GND}
N 140 -60 160 -60 {lab=GND}
N 140 -340 160 -340 {lab=VDD}
N 140 -360 140 -340 {lab=VDD}
N 140 -200 140 -60 {lab=GND}
N 140 -220 160 -220 {lab=GND}
N 140 -200 160 -200 {lab=GND}
N 140 -320 160 -320 {lab=VDD}
N 140 -340 140 -320 {lab=VDD}
N 460 -280 500 -280 {lab=pad}
N 120 -100 160 -100 {lab=#net1}
N 120 -120 120 -100 {lab=#net1}
N 120 -140 160 -140 {lab=#net1}
N 120 -120 160 -120 {lab=#net1}
N -20 -60 -20 -40 {lab=GND}
N -20 -160 160 -160 {lab=#net2}
N -20 -160 -20 -120 {lab=#net2}
N 60 -60 60 -40 {lab=GND}
N 60 -140 120 -140 {lab=#net1}
N 60 -140 60 -120 {lab=#net1}
N 140 -260 160 -260 {lab=VDD}
N 140 -320 140 -260 {lab=VDD}
N -100 -60 -100 -40 {lab=GND}
N -100 -280 -100 -120 {lab=#net3}
N -100 -280 160 -280 {lab=#net3}
N 500 -60 500 -40 {lab=GND}
N 500 -280 500 -120 {lab=pad}
N 140 -220 140 -200 {lab=GND}
N 120 -140 120 -120 {lab=#net1}
C {devices/title.sym} -430 60 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -520 -150 0 0 {name=SIMULATION
only_toplevel=false 
value="
.control
save all

* I/V curve for Hi output
alter vi=3.3
dc vpad 1.8 3.29 0.01
let z_hi = (vdd-pad)/i(vpad)

* I/V curve for Lo output
alter vi=0
dc vpad 0.01 1.5 0.01
let z_lo = -pad/i(vpad)

* Plot
plot dc2.z_lo dc1.z_hi

* Temp curve for Hi output at mid point (2.55V)
alter vi=3.3
alter vpad=2.55
dc temp -20 120 5
let z_hi = (vdd-pad)/i(vpad)

* Temp curve for Lo output at mid point (0.75V)
alter vi=0
alter vpad=0.75
dc temp -20 120 5
let z_lo = -pad/i(vpad)

* Plot temp curves
plot dc4.z_lo dc3.z_hi

* Maximum trim
alter vta=3.3
alter vtb=3.3

* Max: I/V curve for Hi output
alter vi=3.3
dc vpad 1.8 3.29 0.01
let z_hi = (vdd-pad)/i(vpad)

* Max: I/V curve for Lo output
alter vi=0
dc vpad 0.01 1.5 0.01
let z_lo = -pad/i(vpad)

* Minimum trim
alter vta=0
alter vtb=0

* Min: I/V curve for Hi output
alter vi=3.3
dc vpad 1.8 3.29 0.01
let z_hi = (vdd-pad)/i(vpad)

* Min: I/V curve for Lo output
alter vi=0
dc vpad 0.01 1.5 0.01
let z_lo = -pad/i(vpad)

* Plot trim range
plot dc2.z_lo dc1.z_hi dc6.z_lo dc5.z_hi dc8.z_lo dc7.z_hi

.endc
.end
"}
C {devices/code.sym} -380 -150 0 0 {name=MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice typical
.lib sm141064.ngspice res_typical
.lib sm141064.ngspice diode_typical
"
spice_ignore=false}
C {devices/vsource.sym} -200 -90 0 1 {name=V1 value=3.3 savecurrent=true}
C {fstx/fstx_top.sym} 310 -210 0 0 {name=x1}
C {vdd_loc.sym} -200 -140 0 0 {name=l2 lab=VDD}
C {gnd_loc.sym} -200 -40 0 0 {name=l3 lab=GND}
C {gnd_loc.sym} 140 -40 0 1 {name=l4 lab=GND}
C {vdd_loc.sym} 140 -360 0 0 {name=l5 lab=VDD}
C {devices/lab_wire.sym} 500 -280 0 1 {name=p1 sig_type=std_logic lab=pad}
C {devices/vsource.sym} -20 -90 0 1 {name=Vta value=3.3 savecurrent=false}
C {gnd_loc.sym} -20 -40 0 0 {name=l6 lab=GND}
C {devices/vsource.sym} 60 -90 0 1 {name=Vtb value=0 savecurrent=false}
C {gnd_loc.sym} 60 -40 0 0 {name=l7 lab=GND}
C {devices/vsource.sym} -100 -90 0 1 {name=Vi value=3.3 savecurrent=false}
C {gnd_loc.sym} -100 -40 0 0 {name=l8 lab=GND}
C {devices/vsource.sym} 500 -90 0 0 {name=Vpad value=0 savecurrent=true}
C {gnd_loc.sym} 500 -40 0 1 {name=Vpad1 lab=GND
value=0}
