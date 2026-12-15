v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 0 -40 0 -20 {lab=GND}
N 0 -120 0 -100 {lab=#net1}
N -60 -120 0 -120 {lab=#net1}
C {gf180mcu_fd_pr/diode_nd2ps_03v3.sym} 0 -70 2 0 {name=D1
model=diode_nd2ps_03v3
r_w=1.18u
r_l=0.83u
m=1}
C {gnd_loc.sym} 0 -20 0 0 {name=l25 lab=GND sim_pinnumber=1}
C {devices/ipin.sym} -60 -120 0 0 {name=p4 lab=d sim_pinnumber=2}
C {devices/title.sym} -430 120 0 0 {name=l1 author="Sylvain Munaut"}
