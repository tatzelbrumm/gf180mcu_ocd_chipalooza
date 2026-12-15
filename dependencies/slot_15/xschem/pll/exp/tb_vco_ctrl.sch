v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -620 -260 -620 -240 {lab=GND}
N -620 -340 -620 -320 {lab=VDD}
N -620 -260 -620 -240 {lab=GND}
N -520 -260 -520 -240 {lab=GND}
N -520 -260 -520 -240 {lab=GND}
N -520 -360 -520 -320 {lab=ctrl}
N -260 -320 -260 -300 {lab=#net1}
N -320 -120 -260 -120 {lab=#net2}
N -320 -120 -320 -70 {lab=#net2}
N -320 -70 -300 -70 {lab=#net2}
N -260 -140 -260 -100 {lab=#net2}
N -260 -40 -260 -20 {lab=GND}
N -320 -220 -260 -220 {lab=#net3}
N -320 -270 -320 -220 {lab=#net3}
N -320 -270 -300 -270 {lab=#net3}
N -260 -240 -260 -200 {lab=#net3}
N 0 -40 0 -20 {lab=GND}
N 0 -220 0 -200 {lab=VDD}
N -260 -400 -260 -380 {lab=VDD}
N -360 -170 -300 -170 {lab=ctrl}
N 160 -320 160 -300 {lab=#net4}
N 100 -120 160 -120 {lab=#net5}
N 100 -120 100 -70 {lab=#net5}
N 100 -70 120 -70 {lab=#net5}
N 160 -140 160 -100 {lab=#net5}
N 160 -40 160 -20 {lab=GND}
N 100 -220 160 -220 {lab=#net6}
N 100 -270 100 -220 {lab=#net6}
N 100 -270 120 -270 {lab=#net6}
N 160 -240 160 -200 {lab=#net6}
N 160 -400 160 -380 {lab=VDD}
N 0 -140 0 -100 {lab=#net7}
N -60 -120 0 -120 {lab=#net7}
N -60 -170 -60 -120 {lab=#net7}
N -60 -170 -40 -170 {lab=#net7}
N 0 -120 50 -120 {lab=#net7}
N 50 -120 100 -170 {lab=#net7}
N 100 -170 120 -170 {lab=#net7}
N -100 -70 -40 -70 {lab=ctrl}
N 420 -40 420 -20 {lab=GND}
N 420 -220 420 -200 {lab=VDD}
N 580 -320 580 -300 {lab=#net8}
N 520 -120 580 -120 {lab=#net9}
N 520 -120 520 -70 {lab=#net9}
N 520 -70 540 -70 {lab=#net9}
N 580 -140 580 -100 {lab=#net9}
N 580 -40 580 -20 {lab=GND}
N 520 -220 580 -220 {lab=#net10}
N 520 -270 520 -220 {lab=#net10}
N 520 -270 540 -270 {lab=#net10}
N 580 -240 580 -200 {lab=#net10}
N 580 -400 580 -380 {lab=VDD}
N 420 -140 420 -100 {lab=#net11}
N 420 -120 470 -120 {lab=#net11}
N 470 -120 520 -170 {lab=#net11}
N 520 -170 540 -170 {lab=#net11}
N 320 -70 380 -70 {lab=ctrl}
N 280 -760 280 -740 {lab=VDD}
N 340 -710 500 -710 {lab=bias_p}
N 280 -660 340 -660 {lab=bias_p}
N 340 -710 340 -660 {lab=bias_p}
N 280 -680 280 -660 {lab=bias_p}
N 320 -710 340 -710 {lab=bias_p}
N 280 -660 280 -640 {lab=bias_p}
N 280 -580 280 -560 {lab=GND}
N 360 -170 380 -170 {lab=bias_p}
N 840 -40 840 -20 {lab=GND}
N 840 -220 840 -200 {lab=VDD}
N 1100 -320 1100 -300 {lab=#net12}
N 1040 -120 1100 -120 {lab=#net13}
N 1040 -120 1040 -70 {lab=#net13}
N 1040 -70 1060 -70 {lab=#net13}
N 1100 -140 1100 -100 {lab=#net13}
N 1100 -40 1100 -20 {lab=GND}
N 1040 -220 1100 -220 {lab=#net14}
N 1040 -270 1040 -220 {lab=#net14}
N 1040 -270 1060 -270 {lab=#net14}
N 1100 -240 1100 -200 {lab=#net14}
N 1100 -400 1100 -380 {lab=VDD}
N 840 -140 840 -100 {lab=#net15}
N 840 -120 890 -120 {lab=#net15}
N 990 -120 1040 -170 {lab=#net15}
N 1040 -170 1060 -170 {lab=#net15}
N 740 -70 800 -70 {lab=ctrl}
N 780 -170 800 -170 {lab=bias_p}
N 890 -120 990 -120 {lab=#net15}
N 960 -140 960 -120 {lab=#net15}
N 920 -170 920 -120 {lab=#net15}
N 960 -220 960 -200 {lab=VDD}
C {devices/title.sym} -480 70 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -690 -130 0 0 {name=SIMULATION
only_toplevel=false 
value="
.include "tb_vco_ctrl.save"
.control
* Save everything
save all

* Operating point
op
write "tb_vco_ctrl.raw"

* DC sweep
dc v2 0 3.3 0.01

plot i(Vmeas1) i(Vmeas2) i(Vmeas3) i(Vmeas4)

* AC simulation
ac dec 100 10 1G

let r1 = db(i(Vmeas1))
let r2 = db(i(Vmeas2))
let r3 = db(i(Vmeas3))
let r4 = db(i(Vmeas4))

let rel1 = r1 - r1[0]
let rel2 = r2 - r2[0]
let rel3 = r3 - r3[0]
let rel4 = r4 - r4[0]

plot rel1 rel2 rel3 rel4

.endc


.end
"}
C {devices/vsource.sym} -620 -290 0 0 {name=V1 value=3.3 savecurrent=false}
C {devices/code.sym} -550 -130 0 0 {name=TT_MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice ss
.lib sm141064.ngspice res_typical
"
spice_ignore=false}
C {vdd_loc.sym} -620 -340 0 0 {name=l2 lab=VDD}
C {gnd_loc.sym} -620 -240 0 0 {name=l3 lab=GND}
C {devices/vsource.sym} -520 -290 0 0 {name=V2 value="DC 1.5 AC 0.1" savecurrent=false}
C {gnd_loc.sym} -520 -240 0 0 {name=l30 lab=GND}
C {gf180mcu_fd_pr/pfet3_03v3.sym} -280 -270 0 0 {name=M1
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
C {vdd_loc.sym} -260 -400 0 1 {name=l17 lab=VDD}
C {gnd_loc.sym} -260 -20 0 0 {name=l18 lab=GND}
C {gf180mcu_fd_pr/nfet3_03v3.sym} -280 -70 0 0 {name=M3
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} -280 -170 0 0 {name=M2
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
C {gf180mcu_fd_pr/pfet3_03v3.sym} -20 -70 0 0 {name=M26
L=0.3u
W=9u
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
C {gnd_loc.sym} 0 -20 0 0 {name=l37 lab=GND}
C {vdd_loc.sym} 0 -220 0 0 {name=l9 lab=VDD}
C {gf180mcu_fd_pr/pfet3_03v3.sym} -20 -170 0 0 {name=M4
L=1u
W=9u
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
C {devices/lab_wire.sym} -520 -360 0 1 {name=p22 sig_type=std_logic lab=ctrl}
C {devices/ammeter.sym} -260 -350 0 0 {name=Vmeas1 savecurrent=true spice_ignore=0}
C {devices/lab_wire.sym} -360 -170 0 0 {name=p1 sig_type=std_logic lab=ctrl}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 140 -270 0 0 {name=M5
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
C {vdd_loc.sym} 160 -400 0 1 {name=l4 lab=VDD}
C {gnd_loc.sym} 160 -20 0 0 {name=l5 lab=GND}
C {gf180mcu_fd_pr/nfet3_03v3.sym} 140 -70 0 0 {name=M6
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} 140 -170 0 0 {name=M7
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
C {devices/ammeter.sym} 160 -350 0 0 {name=Vmeas2 savecurrent=true spice_ignore=0}
C {devices/lab_wire.sym} -100 -70 0 0 {name=p3 sig_type=std_logic lab=ctrl}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 400 -70 0 0 {name=M8
L=0.3u
W=20u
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
C {gnd_loc.sym} 420 -20 0 0 {name=l6 lab=GND}
C {vdd_loc.sym} 420 -220 0 0 {name=l7 lab=VDD}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 560 -270 0 0 {name=M10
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
C {vdd_loc.sym} 580 -400 0 1 {name=l8 lab=VDD}
C {gnd_loc.sym} 580 -20 0 0 {name=l10 lab=GND}
C {gf180mcu_fd_pr/nfet3_03v3.sym} 560 -70 0 0 {name=M11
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} 560 -170 0 0 {name=M12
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
C {devices/ammeter.sym} 580 -350 0 0 {name=Vmeas3 savecurrent=true spice_ignore=0}
C {devices/lab_wire.sym} 320 -70 0 0 {name=p2 sig_type=std_logic lab=ctrl}
C {devices/isource.sym} 280 -610 0 0 {name=I0 value=10u}
C {gf180mcu_fd_pr/annotate_op.sym} -590 -440 0 0 {name=h1
descr="Annotate OP"
tclcommand="set show_hidden_texts 1; xschem annotate_op"}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 300 -710 0 1 {name=M17
L=1.0u
W=20u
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
C {vdd_loc.sym} 280 -760 0 1 {name=l19 lab=VDD}
C {devices/lab_wire.sym} 340 -710 0 1 {name=p15 sig_type=std_logic lab=bias_p}
C {gnd_loc.sym} 280 -560 0 0 {name=l20 lab=GND}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 400 -170 0 0 {name=M18
L=1.0u
W=20u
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
C {devices/lab_wire.sym} 360 -170 0 0 {name=p5 sig_type=std_logic lab=bias_p}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 820 -70 0 0 {name=M9
L=0.3u
W=40u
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
C {gnd_loc.sym} 840 -20 0 0 {name=l11 lab=GND}
C {vdd_loc.sym} 840 -220 0 0 {name=l12 lab=VDD}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 1080 -270 0 0 {name=M13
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
C {vdd_loc.sym} 1100 -400 0 1 {name=l13 lab=VDD}
C {gnd_loc.sym} 1100 -20 0 0 {name=l14 lab=GND}
C {gf180mcu_fd_pr/nfet3_03v3.sym} 1080 -70 0 0 {name=M14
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
C {gf180mcu_fd_pr/nfet3_03v3.sym} 1080 -170 0 0 {name=M15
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
C {devices/ammeter.sym} 1100 -350 0 0 {name=Vmeas4 savecurrent=true spice_ignore=0}
C {devices/lab_wire.sym} 740 -70 0 0 {name=p4 sig_type=std_logic lab=ctrl}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 820 -170 0 0 {name=M16
L=1.0u
W=5u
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
C {devices/lab_wire.sym} 780 -170 0 0 {name=p6 sig_type=std_logic lab=bias_p}
C {gf180mcu_fd_pr/pfet3_03v3.sym} 940 -170 0 0 {name=M19
L=1u
W=9u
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
C {vdd_loc.sym} 960 -220 0 0 {name=l15 lab=VDD}
