v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 140 -90 140 -60 {
lab=vss}
N 140 -60 360 -60 {
lab=vss}
N 360 -90 360 -60 {
lab=vss}
N 140 -120 150 -120 {
lab=vss}
N 150 -120 150 -70 {
lab=vss}
N 140 -70 150 -70 {
lab=vss}
N 350 -120 360 -120 {
lab=vss}
N 350 -120 350 -70 {
lab=vss}
N 350 -70 360 -70 {
lab=vss}
N 70 -120 100 -120 {
lab=inm}
N 60 -120 70 -120 {
lab=inm}
N 400 -120 440 -120 {
lab=inp}
N 140 -340 140 -150 {
lab=#net1}
N 140 -440 140 -400 {
lab=vdd}
N 130 -370 140 -370 {
lab=vdd}
N 130 -420 130 -370 {
lab=vdd}
N 130 -420 140 -420 {
lab=vdd}
N 140 -320 200 -320 {
lab=#net1}
N 200 -370 200 -320 {
lab=#net1}
N 180 -370 200 -370 {
lab=#net1}
N 360 -440 360 -400 {
lab=vdd}
N 140 -440 360 -440 {
lab=vdd}
N 360 -370 370 -370 {
lab=vdd}
N 370 -420 370 -370 {
lab=vdd}
N 360 -420 370 -420 {
lab=vdd}
N 200 -370 320 -370 {
lab=#net1}
N 360 -340 360 -150 {
lab=outb}
N 360 -250 520 -250 {
lab=outb}
N 600 -100 600 -60 {
lab=vss}
N 360 -60 600 -60 {
lab=vss}
N 520 -130 560 -130 {
lab=outb}
N 520 -250 520 -130 {
lab=outb}
N 600 -130 610 -130 {
lab=vss}
N 610 -130 610 -80 {
lab=vss}
N 600 -80 610 -80 {
lab=vss}
N 600 -340 600 -160 {
lab=out}
N 520 -370 560 -370 {
lab=outb}
N 520 -370 520 -250 {
lab=outb}
N 600 -440 600 -400 {
lab=vdd}
N 360 -440 600 -440 {
lab=vdd}
N 600 -370 610 -370 {
lab=vdd}
N 610 -420 610 -370 {
lab=vdd}
N 600 -420 610 -420 {
lab=vdd}
N 600 -250 680 -250 {
lab=out}
N 60 -180 440 -180 {
lab=inp}
N 440 -180 440 -120 {
lab=inp}
N 60 -60 140 -60 {
lab=vss}
N 60 -440 140 -440 {
lab=vdd}
N 860 -100 860 -60 {
lab=vss}
N 780 -60 860 -60 {
lab=vss}
N 800 -130 800 -60 {
lab=vss}
N 800 -130 820 -130 {
lab=vss}
N 860 -180 860 -160 {
lab=outb}
N 860 -130 870 -130 {
lab=vss}
N 870 -130 870 -80 {
lab=vss}
N 860 -80 870 -80 {
lab=vss}
N 740 -60 780 -60 {
lab=vss}
N 600 -60 740 -60 {
lab=vss}
N 860 -440 860 -400 {
lab=vdd}
N 600 -440 860 -440 {
lab=vdd}
N 800 -370 820 -370 {
lab=vdd}
N 800 -440 800 -370 {
lab=vdd}
N 860 -370 870 -370 {
lab=vdd}
N 870 -420 870 -370 {
lab=vdd}
N 860 -420 870 -420 {
lab=vdd}
N 860 -340 860 -320 {
lab=outb}
C {symbols/nfet_03v3.sym} 120 -120 0 0 {name=M1
L=0.28u
W=3.6u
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
C {symbols/nfet_03v3.sym} 380 -120 0 1 {name=M2
L=0.28u
W=3.6u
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
C {symbols/pfet_03v3.sym} 160 -370 0 1 {name=M3
L=0.28u
W=7.2u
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
C {symbols/pfet_03v3.sym} 340 -370 0 0 {name=M4
L=0.28u
W=7.2u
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
C {symbols/nfet_03v3.sym} 580 -130 0 0 {name=M5
L=0.28u
W=3.6u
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
C {symbols/pfet_03v3.sym} 580 -370 0 0 {name=M6
L=0.28u
W=7.2u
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
C {ipin.sym} 60 -120 0 0 {name=p1 lab=inm}
C {ipin.sym} 60 -180 0 0 {name=p2 lab=inp}
C {opin.sym} 680 -250 0 0 {name=p3 lab=out}
C {ipin.sym} 60 -440 0 0 {name=p4 lab=vdd}
C {ipin.sym} 60 -60 0 0 {name=p5 lab=vss}
C {symbols/nfet_03v3.sym} 840 -130 0 0 {name=M7
L=0.28u
W=0.6u
nf=1
m=2
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} 840 -370 0 0 {name=M8
L=0.28u
W=1.2u
nf=1
m=2
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_pin.sym} 360 -230 0 0 {name=p6 sig_type=std_logic lab=outb}
C {lab_pin.sym} 860 -320 0 0 {name=p7 sig_type=std_logic lab=outb}
C {lab_pin.sym} 860 -180 0 0 {name=p8 sig_type=std_logic lab=outb}
