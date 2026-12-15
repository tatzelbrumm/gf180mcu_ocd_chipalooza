v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 340 -640 340 -520 {
lab=#net1}
N 340 -460 340 -400 {
lab=vss}
N 330 -490 340 -490 {
lab=vss}
N 330 -490 330 -440 {
lab=vss}
N 330 -440 340 -440 {
lab=vss}
N 260 -400 340 -400 {
lab=vss}
N 760 -1220 760 -1180 {
lab=vdd}
N 750 -1150 760 -1150 {
lab=vdd}
N 750 -1200 750 -1150 {
lab=vdd}
N 750 -1200 760 -1200 {
lab=vdd}
N 800 -1150 860 -1150 {
lab=#net2}
N 760 -1220 860 -1220 {
lab=vdd}
N 660 -1220 760 -1220 {
lab=vdd}
N 860 -1220 1060 -1220 {
lab=vdd}
N 1010 -1150 1210 -1150 {
lab=#net2}
N 1160 -1150 1160 -1000 {
lab=#net2}
N 760 -1010 770 -1010 {
lab=vdd}
N 760 -610 820 -610 {
lab=vss}
N 760 -980 760 -640 {
lab=vrep}
N 760 -1120 760 -1040 {
lab=#net3}
N 680 -490 720 -490 {
lab=#net1}
N 760 -460 760 -400 {
lab=vss}
N 760 -490 770 -490 {
lab=vss}
N 770 -490 770 -440 {
lab=vss}
N 760 -440 770 -440 {
lab=vss}
N 760 -560 760 -520 {
lab=#net4}
N 760 -580 760 -560 {
lab=#net4}
N 680 -610 720 -610 {
lab=vdd}
N 680 -650 680 -610 {
lab=vdd}
N 680 -1010 720 -1010 {
lab=vss}
N 680 -1010 680 -970 {
lab=vss}
N 1150 -880 1150 -840 {
lab=#net5}
N 1170 -880 1170 -840 {
lab=#net6}
N 560 -400 760 -400 {
lab=vss}
N 340 -560 420 -560 {
lab=#net1}
N 420 -560 420 -490 {
lab=#net1}
N 380 -490 420 -490 {
lab=#net1}
N 640 -490 680 -490 {
lab=#net1}
N 1090 -940 1110 -940 {
lab=vdd}
N 1090 -920 1110 -920 {
lab=ibias1}
N 1210 -920 1230 -920 {
lab=vss}
N 1170 -840 1170 -720 {
lab=#net6}
N 760 -840 840 -840 {
lab=vrep}
N 770 -1010 800 -1010 {
lab=vdd}
N 900 -740 900 -700 {
lab=#net7}
N 240 -1040 240 -960 {
lab=vdd}
N 200 -1140 250 -1140 {
lab=GND}
N 310 -1140 360 -1140 {
lab=vss}
N 1110 -820 1110 -720 {
lab=#net5}
N 1110 -820 1150 -820 {
lab=#net5}
N 1150 -840 1150 -820 {
lab=#net5}
N 1210 -1150 1210 -1110 {
lab=#net2}
N 340 -400 560 -400 {
lab=vss}
N 480 -490 520 -490 {
lab=#net1}
N 560 -460 560 -400 {
lab=vss}
N 560 -490 570 -490 {
lab=vss}
N 570 -490 570 -440 {
lab=vss}
N 560 -440 570 -440 {
lab=vss}
N 560 -560 560 -520 {
lab=#net8}
N 440 -490 480 -490 {
lab=#net1}
N 420 -490 440 -490 {
lab=#net1}
N 440 -490 440 -420 {
lab=#net1}
N 440 -420 640 -420 {
lab=#net1}
N 640 -490 640 -420 {
lab=#net1}
N 540 -1220 540 -1180 {
lab=vdd}
N 530 -1150 540 -1150 {
lab=vdd}
N 530 -1200 530 -1150 {
lab=vdd}
N 530 -1200 540 -1200 {
lab=vdd}
N 540 -1220 660 -1220 {
lab=vdd}
N 540 -1120 540 -1100 {
lab=#net9}
N 540 -1100 600 -1100 {
lab=#net9}
N 600 -1150 600 -1100 {
lab=#net9}
N 580 -1150 600 -1150 {
lab=#net9}
N 530 -1010 540 -1010 {
lab=vdd}
N 540 -980 540 -960 {
lab=#net8}
N 540 -960 600 -960 {
lab=#net8}
N 600 -1010 600 -960 {
lab=#net8}
N 580 -1010 600 -1010 {
lab=#net8}
N 540 -1100 540 -1040 {
lab=#net9}
N 530 -1150 530 -1010 {
lab=vdd}
N 560 -960 560 -560 {
lab=#net8}
N 860 -1150 1010 -1150 {
lab=#net2}
N 940 -940 1020 -940 {
lab=#net2}
N 910 -1220 910 -940 {
lab=vdd}
N 910 -900 910 -880 {
lab=#net8}
N 560 -880 910 -880 {
lab=#net8}
N 760 -940 800 -940 {
lab=vrep}
N 860 -940 880 -940 {
lab=#net10}
N 1020 -1150 1020 -940 {
lab=#net2}
N 900 -840 900 -800 {
lab=vss}
N 820 -840 820 -760 {
lab=vrep}
C {symbols/nfet_03v3.sym} 360 -490 0 1 {name=M2
L=0.5u
W=4u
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
C {symbols/pfet_03v3.sym} 780 -1150 0 1 {name=M8
L=0.5u
W=8u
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
C {r2r_opamp.sym} 1210 -880 3 0 {name=x1}
C {symbols/pfet_03v3.sym} 740 -1010 0 0 {name=M4
L=0.28u
W=24u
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
C {symbols/nfet_03v3.sym} 740 -610 0 0 {name=M10
L=0.28u
W=12u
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
C {symbols/nfet_03v3.sym} 740 -490 0 0 {name=M11
L=0.5u
W=4u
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
C {lab_pin.sym} 680 -970 3 0 {name=p3 sig_type=std_logic lab=vss}
C {lab_pin.sym} 680 -650 1 0 {name=p4 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1230 -920 2 0 {name=p6 sig_type=std_logic lab=vss}
C {lab_pin.sym} 1090 -940 0 0 {name=p7 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1090 -920 0 0 {name=p8 sig_type=std_logic lab=ibias1}
C {lab_pin.sym} 820 -610 2 0 {name=p25 sig_type=std_logic lab=vss}
C {lab_pin.sym} 800 -1010 0 1 {name=p26 sig_type=std_logic lab=vdd}
C {lab_wire.sym} 800 -840 0 0 {name=p34 sig_type=std_logic lab=vrep}
C {capa.sym} 820 -730 0 0 {name=C2
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 820 -700 2 0 {name=p35 sig_type=std_logic lab=vss}
C {lab_pin.sym} 260 -400 2 1 {name=p1 sig_type=std_logic lab=vss}
C {lab_pin.sym} 540 -1220 0 0 {name=p2 sig_type=std_logic lab=vdd}
C {vsource.sym} 1170 -690 0 0 {name=V1 value="0.6" savecurrent=false}
C {gnd.sym} 1170 -660 0 0 {name=l1 lab=GND}
C {isource.sym} 340 -670 0 0 {name=I0 value=4u}
C {vsource.sym} 240 -930 0 0 {name=V2 value=3.3 savecurrent=false}
C {gnd.sym} 240 -900 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 240 -1040 1 0 {name=p5 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 340 -700 1 0 {name=p9 sig_type=std_logic lab=vdd}
C {res.sym} 280 -1140 1 0 {name=R2
value=1m
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 360 -1140 2 0 {name=p10 sig_type=std_logic lab=vss}
C {gnd.sym} 200 -1140 0 0 {name=l3 lab=GND}
C {vsource.sym} 1110 -690 0 0 {name=V3 value="0.6 ac=1" savecurrent=false}
C {isource.sym} 380 -970 0 0 {name=I1 value=5u}
C {lab_pin.sym} 380 -1000 1 0 {name=p11 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 380 -940 3 0 {name=p12 sig_type=std_logic lab=ibias1}
C {gnd.sym} 1110 -660 0 0 {name=l4 lab=GND}
C {code.sym} 1370 -1140 0 0 {name=s1 only_toplevel=false value="
.include /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.option temp=25

.control
save all

ac dec 100 10 1G
run
plot db(v(vrep)) 180/PI*phase(v(vrep))
* plot db(v(vctrlfb)) 180/PI*phase(v(vctrlfb))

.endc
"}
C {capa.sym} 1210 -1080 0 0 {name=C3
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 1210 -1050 2 0 {name=p13 sig_type=std_logic lab=vss}
C {symbols/nfet_03v3.sym} 540 -490 0 0 {name=M1
L=0.5u
W=8u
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
C {symbols/pfet_03v3.sym} 560 -1150 0 1 {name=M3
L=0.5u
W=16u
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
C {symbols/pfet_03v3.sym} 560 -1010 0 1 {name=M5
L=2u
W=40u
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
C {symbols/pfet_03v3.sym} 910 -920 1 1 {name=M6
L=6u
W=40u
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
C {capa.sym} 830 -940 3 1 {name=C1
m=1
value=7p
footprint=1206
device="ceramic capacitor"}
C {res.sym} 900 -770 2 0 {name=R3
value=32K
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 900 -840 2 0 {name=p21 sig_type=std_logic lab=vss}
