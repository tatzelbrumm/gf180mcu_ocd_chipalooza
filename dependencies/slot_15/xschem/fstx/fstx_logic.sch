v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -180 -60 -180 -40 {lab=GND}
N -200 -60 -180 -60 {lab=GND}
N -200 -380 -180 -380 {lab=VDD}
N -180 -400 -180 -380 {lab=VDD}
N -80 -60 -80 -40 {lab=GND}
N -80 -400 -80 -380 {lab=VDD}
N -80 -320 -80 -300 {lab=#net1}
N -80 -140 -80 -120 {lab=#net2}
N -80 -220 -80 -200 {lab=out}
N -140 -170 -120 -170 {lab=in}
N -140 -220 -140 -170 {lab=in}
N -140 -270 -120 -270 {lab=in}
N -200 -220 -140 -220 {lab=in}
N 120 -240 120 -220 {lab=out}
N 120 -220 120 -200 {lab=out}
N -80 -220 120 -220 {lab=out}
N 120 -220 220 -220 {lab=out}
N 120 -140 120 -40 {lab=GND}
N 120 -400 120 -300 {lab=VDD}
N 0 -90 60 -270 {lab=b}
N 60 -270 80 -270 {lab=b}
N 60 -170 80 -170 {lab=a}
N 0 -350 60 -170 {lab=a}
N -160 -350 0 -350 {lab=a}
N -200 -300 -160 -300 {lab=a}
N -160 -350 -160 -300 {lab=a}
N -160 -90 0 -90 {lab=b}
N -160 -140 -160 -90 {lab=b}
N -200 -140 -160 -140 {lab=b}
N -140 -270 -140 -220 {lab=in}
N -80 -240 -80 -220 {lab=out}
C {devices/title.sym} -430 120 0 0 {name=l1 author="Sylvain Munaut"}
C {gnd_loc.sym} -180 -40 0 0 {name=l19 lab=GND}
C {devices/ipin.sym} -200 -60 0 0 {name=p1 lab=GND sim_pinnumber=1}
C {devices/ipin.sym} -200 -380 0 0 {name=p3 lab=VDD sim_pinnumber=2}
C {vdd_loc.sym} -180 -400 0 0 {name=l4 lab=VDD}
C {gf180mcu_fd_pr/nfet3_03v3.sym} -100 -170 0 0 {name=M3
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
C {gf180mcu_fd_pr/pfet3_03v3.sym} -100 -350 0 0 {name=M1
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
C {gnd_loc.sym} -80 -40 0 0 {name=l25 lab=GND}
C {vdd_loc.sym} -80 -400 0 0 {name=l26 lab=VDD}
C {devices/opin.sym} 220 -220 0 0 {name=p2 lab=out sim_pinnumber=6}
C {devices/ipin.sym} -200 -220 0 0 {name=p4 lab=in sim_pinnumber=3}
C {gf180mcu_fd_pr/pfet3_03v3.sym} -100 -270 0 0 {name=M2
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} -100 -90 0 0 {name=M4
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} 100 -170 0 0 {name=M6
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
C {gf180mcu_fd_pr/pfet3_03v3.sym} 100 -270 0 0 {name=M5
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
C {gnd_loc.sym} 120 -40 0 0 {name=l2 lab=GND}
C {vdd_loc.sym} 120 -400 0 0 {name=l3 lab=VDD}
C {devices/ipin.sym} -200 -300 0 0 {name=p5 lab=a sim_pinnumber=4}
C {devices/ipin.sym} -200 -140 0 0 {name=p6 lab=b sim_pinnumber=5}
