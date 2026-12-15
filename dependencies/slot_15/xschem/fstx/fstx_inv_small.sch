v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 40 -60 40 -40 {lab=GND}
N 40 -240 40 -220 {lab=VDD}
N -20 -90 0 -90 {lab=in}
N -20 -140 -20 -90 {lab=in}
N -20 -190 0 -190 {lab=in}
N 40 -140 40 -120 {lab=out}
N 40 -140 120 -140 {lab=out}
N -80 -140 -20 -140 {lab=in}
N 40 -160 40 -140 {lab=out}
N -20 -190 -20 -140 {lab=in}
C {devices/title.sym} -430 120 0 0 {name=l1 author="Sylvain Munaut"}
C {gf180mcu_fd_pr/nfet3_03v3.sym} 20 -90 0 0 {name=M2
L=0.3u
W=0.83u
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
sim_pinnumber=3}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 20 -190 0 0 {name=M1
L=0.3u
W=2.0u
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
sim_pinnumber=3}
C {gnd_loc.sym} 40 -40 0 0 {name=l25 lab=GND
sim_pinnumber=3}
C {vdd_loc.sym} 40 -240 0 0 {name=l26 lab=VDD
sim_pinnumber=3}
C {devices/opin.sym} 120 -140 0 0 {name=p2 lab=out sim_pinnumber=4}
C {devices/ipin.sym} -80 -140 0 0 {name=p4 lab=in sim_pinnumber=3}
