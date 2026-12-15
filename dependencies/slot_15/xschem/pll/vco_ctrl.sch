v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 200 -340 200 -320 {lab=VDD}
N -100 -340 -100 -320 {lab=VDD}
N -120 -320 -100 -320 {lab=VDD}
N -120 -60 -100 -60 {lab=GND}
N -100 -60 -100 -40 {lab=GND}
N 140 -140 200 -140 {lab=#net1}
N 140 -140 140 -90 {lab=#net1}
N 140 -90 160 -90 {lab=#net1}
N 200 -140 200 -120 {lab=#net1}
N 200 -60 200 -40 {lab=GND}
N 140 -240 200 -240 {lab=bias_vco}
N 140 -290 140 -240 {lab=bias_vco}
N 140 -290 160 -290 {lab=bias_vco}
N 200 -240 200 -220 {lab=bias_vco}
N 200 -240 300 -240 {lab=bias_vco}
N 40 -60 40 -40 {lab=GND}
N -100 -240 40 -240 {lab=ibias_shift}
N 40 -190 40 -120 {lab=ibias_shift}
N 40 -190 160 -190 {lab=ibias_shift}
N -20 -90 0 -90 {lab=ctrl}
N -20 -140 -20 -90 {lab=ctrl}
N -100 -140 -20 -140 {lab=ctrl}
N 200 -160 200 -140 {lab=#net1}
N 200 -260 200 -240 {lab=bias_vco}
N 40 -240 40 -190 {lab=ibias_shift}
C {devices/title.sym} -440 60 0 0 {name=l1 author="Sylvain Munaut"}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 180 -290 0 0 {name=M1
L=0.5u
W=9.0u
body=VDD
nf=2
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {vdd_loc.sym} 200 -340 0 1 {name=l17 lab=VDD}
C {gnd_loc.sym} 200 -40 0 0 {name=l18 lab=GND}
C {gf180mcu_fd_pr/nfet3_03v3.sym} 180 -90 0 0 {name=M3
L=0.5u
W=2u
body=GND
nf=2
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet3_03v3.sym} 180 -190 0 0 {name=M2
L=0.28u
W=2u
body=GND
nf=2
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {devices/ipin.sym} -120 -320 0 0 {name=p1 lab=VDD sim_pinnumber=2
}
C {devices/ipin.sym} -120 -60 0 0 {name=p2 lab=GND sim_pinnumber=1}
C {gnd_loc.sym} -100 -40 0 0 {name=l2 lab=GND}
C {vdd_loc.sym} -100 -340 0 0 {name=l3 lab=VDD}
C {devices/ipin.sym} -100 -140 0 0 {name=p3 lab=ctrl sim_pinnumber=3
}
C {devices/opin.sym} 300 -240 2 1 {name=p20 lab=bias_vco sim_pinnumber=5}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 20 -90 0 0 {name=M4
L=0.3u
W=18u
body=VDD
nf=4
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {gnd_loc.sym} 40 -40 0 0 {name=l11 lab=GND}
C {devices/ipin.sym} -100 -240 0 0 {name=p4 lab=ibias_shift sim_pinnumber=4
}
