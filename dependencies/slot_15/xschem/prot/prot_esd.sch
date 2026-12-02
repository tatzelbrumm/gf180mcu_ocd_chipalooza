v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -220 -100 -220 -80 {lab=GND}
N -240 -100 -220 -100 {lab=GND}
N -240 -180 -80 -180 {lab=PAD}
N -80 -180 -80 -160 {lab=PAD}
N -80 -100 -80 -80 {lab=GND}
N 80 -100 80 -80 {lab=GND}
N 80 -180 80 -160 {lab=PAD}
N -80 -180 80 -180 {lab=PAD}
N 240 -130 240 -80 {lab=GND}
N 220 -130 240 -130 {lab=GND}
N 190 -110 190 -80 {lab=GND}
N 120 -130 160 -130 {lab=gate[0:1]}
C {devices/title.sym} -430 120 0 0 {name=l1 author="Sylvain Munaut"}
C {gnd_loc.sym} -220 -80 0 0 {name=l19 lab=GND}
C {devices/ipin.sym} -240 -100 0 0 {name=p1 lab=GND sim_pinnumber=1}
C {devices/iopin.sym} -240 -180 0 1 {name=p2 lab=PAD sim_pinnumber=2}
C {gf180mcu_fd_pr/diode_nd2ps_03v3.sym} -80 -130 2 0 {name=D1
model=diode_nd2ps_03v3
r_w=28u
r_l=1.5u
m=6}
C {gnd_loc.sym} -80 -80 0 0 {name=l2 lab=GND}
C {gf180mcu_fd_pr/nfet3_03v3_dss.sym} 100 -130 0 1 {name=M1[0:1]
L=0.3u
W=150u
body=GND
nf=6
m=1
d_sab=1.78u
s_sab=0
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3_dss
spiceprefix=X
}
C {gnd_loc.sym} 80 -80 0 0 {name=l3 lab=GND}
C {gnd_loc.sym} 240 -80 0 0 {name=l4 lab=GND}
C {gnd_loc.sym} 190 -80 0 0 {name=l5 lab=GND}
C {gf180mcu_fd_pr/ppolyf_u.sym} 190 -130 3 0 {name=R1[0:1]
W=1e-6
L=6e-6
model=ppolyf_u
spiceprefix=X
m=2}
C {devices/lab_wire.sym} 150 -130 3 0 {name=p3 sig_type=std_logic lab=gate[0:1]}
