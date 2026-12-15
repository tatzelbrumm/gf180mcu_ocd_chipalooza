v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 360 -60 360 -20 {
lab=GND}
N 360 -560 360 -520 {
lab=vdd}
N 360 -490 370 -490 {
lab=vdd}
N 370 -540 370 -490 {
lab=vdd}
N 360 -540 370 -540 {
lab=vdd}
N 280 -490 280 -450 {
lab=vbiasp}
N 280 -490 320 -490 {
lab=vbiasp}
N 280 -90 320 -90 {
lab=vin}
N 80 -20 360 -20 {
lab=GND}
N 360 -300 470 -300 {
lab=vout}
N 360 -90 400 -90 {
lab=vdd}
N 600 -560 600 -520 {
lab=vdd}
N 600 -490 610 -490 {
lab=vdd}
N 610 -540 610 -490 {
lab=vdd}
N 600 -540 610 -540 {
lab=vdd}
N 520 -490 560 -490 {
lab=vbiasp}
N 360 -560 600 -560 {
lab=vdd}
N 520 -490 520 -450 {
lab=vbiasp}
N 520 -450 600 -450 {
lab=vbiasp}
N 600 -460 600 -450 {
lab=vbiasp}
N 600 -70 600 -20 {
lab=GND}
N 360 -20 600 -20 {
lab=GND}
N 280 -450 520 -450 {
lab=vbiasp}
N 240 -90 280 -90 {
lab=vin}
N 240 -180 240 -90 {
lab=vin}
N 140 -180 240 -180 {
lab=vin}
N 600 -450 600 -400 {
lab=vbiasp}
N 360 -340 360 -120 {
lab=vout}
N 600 -340 600 -130 {
lab=#net1}
N 80 -60 80 -20 {
lab=GND}
N 80 -560 80 -120 {
lab=vdd}
N 80 -560 360 -560 {
lab=vdd}
N 140 -60 140 -20 {
lab=GND}
N 140 -180 140 -120 {
lab=vin}
N 360 -460 360 -400 {
lab=#net2}
N 590 -490 600 -490 {
lab=vdd}
C {symbols/pfet_03v3.sym} 340 -490 0 0 {name=M11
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
C {symbols/pfet_03v3.sym} 340 -90 0 0 {name=M10
L=0.28u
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
C {lab_wire.sym} 400 -90 0 1 {name=p14 sig_type=std_logic lab=vdd}
C {symbols/pfet_03v3.sym} 580 -490 0 0 {name=M12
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
C {lab_wire.sym} 480 -560 0 0 {name=p1 sig_type=std_logic lab=vdd}
C {lab_wire.sym} 490 -450 0 0 {name=p2 sig_type=std_logic lab=vbiasp}
C {ammeter.sym} 600 -370 0 0 {name=Vmeas savecurrent=true spice_ignore=0}
C {ammeter.sym} 360 -370 0 0 {name=Vmeas1 savecurrent=true spice_ignore=0}
C {gnd.sym} 400 -20 0 0 {name=l1 lab=GND}
C {vsource.sym} 140 -90 0 0 {name=V1 value="0.5 ac=1" savecurrent=false}
C {vsource.sym} 80 -90 0 0 {name=V2 value=3 savecurrent=false}
C {lab_wire.sym} 460 -300 0 0 {name=p3 sig_type=std_logic lab=vout}
C {lab_wire.sym} 220 -180 0 0 {name=p4 sig_type=std_logic lab=vin}
C {code.sym} 790 -520 0 0 {name=s2 only_toplevel=false value="
.include /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.option temp=25

.control
save all

op
echo IAMP=$&i(Vmeas1) ISRC=$&i(Vmeas)
echo VBIASP=$&v(vbiasp)

ac dec 100 1000K 1G
run
plot db(v(vout)) 180/PI*phase(v(vout))

.endc
"}
C {isource.sym} 600 -100 0 0 {name=I0 value=10u}
