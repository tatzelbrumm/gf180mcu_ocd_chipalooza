v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {F_vco = 240 MHz
F_pfd = 60 MHz
Kv = 215 MHz / V
Cp = 10 uA} 390 -350 0 0 0.4 0.4 {}
N -280 -40 -260 -40 {lab=GND}
N -260 -40 -260 -20 {lab=GND}
N -140 -40 -140 -20 {lab=GND}
N 0 -40 0 -20 {lab=GND}
N 140 -40 140 -20 {lab=GND}
N -140 -200 -140 -180 {lab=in}
N 0 -200 0 -100 {lab=in}
N -140 -120 -140 -100 {lab=#net1}
N -140 -200 0 -200 {lab=in}
N 140 -200 140 -100 {lab=out}
N 100 -200 140 -200 {lab=out}
N 0 -200 40 -200 {lab=in}
N 140 -200 280 -200 {lab=out}
N -280 -200 -140 -200 {lab=in}
C {devices/title.sym} -440 160 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/ipin.sym} -280 -40 0 0 {name=p2 lab=GND sim_pinnumber=1}
C {gnd_loc.sym} -260 -20 0 0 {name=l2 lab=GND}
C {devices/ipin.sym} -280 -200 0 0 {name=p1 lab=in sim_pinnumber=2
}
C {devices/opin.sym} 280 -200 2 1 {name=p3 lab=out sim_pinnumber=3}
C {gf180mcu_fd_pr/cap_nmos_03v3_b.sym} -140 -70 0 0 {name=C1
W=12.5u
L=5u
model=cap_nmos_03v3_b
spiceprefix=X
m=40}
C {gf180mcu_fd_pr/cap_nmos_03v3_b.sym} 0 -70 0 0 {name=C2
W=12.5u
L=5u
model=cap_nmos_03v3_b
spiceprefix=X
m=2}
C {gf180mcu_fd_pr/cap_nmos_03v3_b.sym} 140 -70 0 0 {name=C3
W=12.5u
L=5u
model=cap_nmos_03v3_b
spiceprefix=X
m=1}
C {gnd_loc.sym} -140 -20 0 0 {name=l3 lab=GND}
C {gnd_loc.sym} 0 -20 0 0 {name=l4 lab=GND}
C {gnd_loc.sym} 140 -20 0 0 {name=l5 lab=GND}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} -140 -150 0 0 {name=R1
W=1u
L=25u
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} 70 -200 1 1 {name=R2
W=1u
L=35u
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {gnd_loc.sym} 70 -180 0 0 {name=l6 lab=GND}
C {gnd_loc.sym} -160 -150 1 0 {name=l7 lab=GND}
