v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -80 -180 -80 -140 {lab=#net1}
N -80 -360 -80 -340 {lab=VDD}
N -80 -80 -80 -60 {lab=GND}
N 120 -180 120 -140 {lab=#net2}
N 120 -360 120 -340 {lab=VDD}
N 120 -80 120 -60 {lab=GND}
N -280 -80 -280 -60 {lab=GND}
N -280 -360 -280 -340 {lab=VDD}
N -280 -280 -280 -240 {lab=#net3}
N -140 -310 -120 -310 {lab=clk}
N -140 -440 -140 -310 {lab=clk}
N -140 -110 -120 -110 {lab=clk}
N -140 -310 -140 -110 {lab=clk}
N 60 -210 80 -210 {lab=clk}
N 60 -440 60 -210 {lab=clk}
N -280 -160 -280 -140 {lab=#net4}
N -80 -260 -80 -240 {lab=#net5}
N -360 -110 -320 -110 {lab=d}
N 120 -260 120 -240 {lab=qn_i}
N 320 -80 320 -60 {lab=GND}
N 260 -310 280 -310 {lab=qn_i}
N 260 -110 280 -110 {lab=qn_i}
N 320 -210 320 -140 {lab=q}
N 260 -260 260 -110 {lab=qn_i}
N 320 -360 320 -340 {lab=VDD}
N -530 -270 -530 -250 {lab=VDD}
N -550 -250 -530 -250 {lab=VDD}
N -550 -190 -530 -190 {lab=GND}
N -530 -190 -530 -170 {lab=GND}
N -140 -440 60 -440 {lab=clk}
N -400 -310 -360 -310 {lab=d}
N -180 -210 -120 -210 {lab=#net4}
N -180 -210 -180 -160 {lab=#net4}
N -280 -160 -180 -160 {lab=#net4}
N -280 -180 -280 -160 {lab=#net4}
N 20 -310 80 -310 {lab=#net5}
N 20 -260 20 -110 {lab=#net5}
N 20 -110 80 -110 {lab=#net5}
N -80 -260 20 -260 {lab=#net5}
N -80 -280 -80 -260 {lab=#net5}
N 20 -310 20 -260 {lab=#net5}
N 120 -260 260 -260 {lab=qn_i}
N 120 -280 120 -260 {lab=qn_i}
N 260 -310 260 -260 {lab=qn_i}
N 320 -210 440 -210 {lab=q}
N 320 -280 320 -210 {lab=q}
N 260 -440 260 -310 {lab=qn_i}
N 260 -440 440 -440 {lab=qn_i}
N -360 -310 -360 -110 {lab=d}
N -340 -440 -140 -440 {lab=clk}
N -360 -310 -320 -310 {lab=d}
N -340 -210 -320 -210 {lab=clk}
N -340 -440 -340 -210 {lab=clk}
N -400 -440 -340 -440 {lab=clk}
C {gf180mcu_fd_pr/nfet3_03v3.sym} -100 -110 0 0 {name=M1
L=0.28u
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
}
C {gf180mcu_fd_pr/pfet3_03v3.sym} -100 -310 0 0 {name=M2
L=0.28u
W=2u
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} -100 -210 0 0 {name=M3
L=0.28u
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
}
C {vdd_loc.sym} -80 -360 0 0 {name=l11 lab=VDD}
C {gnd_loc.sym} -80 -60 0 0 {name=l12 lab=GND}
C {gf180mcu_fd_pr/nfet3_03v3.sym} 100 -110 0 0 {name=M4
L=0.28u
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
}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 100 -310 0 0 {name=M5
L=0.28u
W=2u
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} 100 -210 0 0 {name=M6
L=0.28u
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
}
C {vdd_loc.sym} 120 -360 0 0 {name=l13 lab=VDD}
C {gf180mcu_fd_pr/pfet3_03v3.sym} -300 -310 0 0 {name=M7
L=0.28u
W=2u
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
C {gf180mcu_fd_pr/pfet3_03v3.sym} -300 -210 0 0 {name=M8
L=0.28u
W=2u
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} -300 -110 0 0 {name=M9
L=0.28u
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
}
C {gnd_loc.sym} -280 -60 0 0 {name=l15 lab=GND}
C {gnd_loc.sym} 120 -60 0 0 {name=l16 lab=GND}
C {vdd_loc.sym} -280 -360 0 0 {name=l17 lab=VDD}
C {gf180mcu_fd_pr/nfet3_03v3.sym} 300 -110 0 0 {name=M10
L=0.28u
W=1.66u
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
C {gnd_loc.sym} 320 -60 0 0 {name=l18 lab=GND}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 300 -310 0 0 {name=M11
L=0.28u
W=4u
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
C {vdd_loc.sym} 320 -360 0 0 {name=l19 lab=VDD}
C {devices/title.sym} -480 70 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/ipin.sym} -550 -250 0 0 {name=p1 lab=VDD sim_pinnumber=2
}
C {devices/ipin.sym} -550 -190 0 0 {name=p4 lab=GND sim_pinnumber=1}
C {gnd_loc.sym} -530 -170 0 1 {name=l2 lab=GND}
C {vdd_loc.sym} -530 -270 0 0 {name=l3 lab=VDD}
C {devices/ipin.sym} -400 -440 0 0 {name=p5 lab=clk sim_pinnumber=3
}
C {devices/ipin.sym} -400 -310 0 0 {name=p22 lab=d sim_pinnumber=4
}
C {devices/opin.sym} 440 -210 2 1 {name=p17 lab=q sim_pinnumber=5}
C {devices/opin.sym} 440 -440 2 1 {name=p21 lab=qn_i sim_pinnumber=6}
