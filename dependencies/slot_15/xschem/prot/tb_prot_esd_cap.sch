v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 110 -180 110 -120 {lab=#net1}
N 110 -60 110 -40 {lab=GND}
N 110 -60 110 -40 {lab=GND}
N 110 -180 240 -180 {lab=#net1}
N 220 -140 220 -40 {lab=GND}
N 220 -140 240 -140 {lab=GND}
C {devices/title.sym} -430 60 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -360 -150 0 0 {name=SIMULATION
only_toplevel=false 
value="
.control
tran 10p 3.3u
plot i(v2)
.endc
.end
"}
C {devices/code.sym} -220 -150 0 0 {name=MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice typical
.lib sm141064.ngspice res_typical
.lib sm141064.ngspice diode_typical
"
spice_ignore=false}
C {devices/vsource.sym} 110 -90 0 1 {name=V2 value="PULSE(0 3.3 0 3.3u 0 1u 5u)" savecurrent=true}
C {gnd_loc.sym} 110 -40 0 0 {name=l6 lab=GND}
C {prot/prot_esd.sym} 320 -160 0 0 {name=x1}
C {gnd_loc.sym} 220 -40 0 0 {name=l2 lab=GND}
