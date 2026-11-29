v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -60 -60 -60 -40 {lab=GND}
N -140 -240 -140 -220 {lab=VDD}
N -140 -140 -140 -90 {lab=#net1}
N -140 -90 -100 -90 {lab=#net1}
N -60 -140 -60 -120 {lab=k0}
N -60 -140 20 -140 {lab=k0}
N -200 -140 -140 -140 {lab=#net1}
N -200 -190 -200 -140 {lab=#net1}
N -200 -190 -180 -190 {lab=#net1}
N 200 -60 200 -40 {lab=GND}
N 280 -240 280 -220 {lab=VDD}
N 280 -140 360 -140 {lab=k1}
N 280 -160 280 -140 {lab=k1}
N 200 -140 200 -120 {lab=#net2}
N 200 -190 240 -190 {lab=#net2}
N 140 -90 160 -90 {lab=#net2}
N 140 -140 140 -90 {lab=#net2}
N 140 -140 200 -140 {lab=#net2}
N -300 -60 -300 -40 {lab=GND}
N -320 -60 -300 -60 {lab=GND}
N -320 -220 -300 -220 {lab=VDD}
N -300 -240 -300 -220 {lab=VDD}
N -140 -160 -140 -140 {lab=#net1}
N 200 -190 200 -140 {lab=#net2}
C {devices/title.sym} -430 120 0 0 {name=l1 author="Sylvain Munaut"}
C {gf180mcu_fd_pr/nfet3_03v3.sym} -80 -90 0 0 {name=M2
L=0.3u
W=2u
body=GND
nf=1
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
C {gf180mcu_fd_pr/pfet3_03v3.sym} -160 -190 0 0 {name=M1
L=0.3u
W=5.0u
body=VDD
nf=1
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
C {gnd_loc.sym} -60 -40 0 0 {name=l25 lab=GND}
C {vdd_loc.sym} -140 -240 0 0 {name=l26 lab=VDD}
C {gf180mcu_fd_pr/nfet3_03v3.sym} 180 -90 0 0 {name=M3
L=0.3u
W=2u
body=GND
nf=1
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
C {gf180mcu_fd_pr/pfet3_03v3.sym} 260 -190 0 0 {name=M4
L=0.3u
W=5.0u
body=VDD
nf=1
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
C {gnd_loc.sym} 200 -40 0 0 {name=l2 lab=GND}
C {vdd_loc.sym} 280 -240 0 0 {name=l3 lab=VDD}
C {gnd_loc.sym} -300 -40 0 0 {name=l19 lab=GND}
C {devices/ipin.sym} -320 -60 0 0 {name=p1 lab=GND sim_pinnumber=1}
C {devices/ipin.sym} -320 -220 0 0 {name=p3 lab=VDD sim_pinnumber=2}
C {vdd_loc.sym} -300 -240 0 0 {name=l4 lab=VDD}
C {devices/opin.sym} 20 -140 0 0 {name=p2 lab=k0 sim_pinnumber=3}
C {devices/opin.sym} 360 -140 0 0 {name=p4 lab=k1 sim_pinnumber=4}
