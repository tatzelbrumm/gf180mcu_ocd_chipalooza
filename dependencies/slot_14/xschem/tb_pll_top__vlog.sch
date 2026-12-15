v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
T {This is a full PLL transient simulation, needs to simulate up to ~50us to achieve lock.
This will take awhile (a few hours on my machine)} 110 -240 0 0 0.4 0.4 {}
N 120 -580 120 -540 {
lab=vdd}
N 120 -480 120 -440 {
lab=GND}
N 420 -550 420 -510 {
lab=clkin}
N 200 -580 200 -540 {
lab=rstb}
N 200 -700 200 -640 {
lab=rstb}
N 200 -480 200 -440 {
lab=GND}
N 120 -680 120 -640 {
lab=vdd}
N 950 -800 950 -780 {
lab=GND}
N 1120 -500 1240 -500 {
lab=vctrl}
N 1220 -500 1220 -460 {
lab=vctrl}
N 950 -720 950 -690 {
lab=#net1}
N 580 -860 580 -800 {
lab=#net2}
N 580 -960 910 -960 {
lab=#net2}
N 910 -860 910 -690 {
lab=#net2}
N 640 -840 640 -800 {
lab=#net3}
N 640 -940 890 -940 {
lab=#net3}
N 890 -840 890 -690 {
lab=#net3}
N 700 -820 700 -800 {
lab=#net4}
N 700 -920 870 -920 {
lab=#net4}
N 870 -820 870 -690 {
lab=#net4}
N 760 -900 850 -900 {
lab=#net5}
N 850 -800 850 -690 {
lab=#net5}
N 420 -560 420 -550 {
lab=clkin}
N 420 -560 660 -560 {
lab=clkin}
N 600 -520 660 -520 {
lab=2*GND,vdd,GND,vdd,2*GND}
N 600 -520 600 -380 {
lab=2*GND,vdd,GND,vdd,2*GND}
N 520 -380 600 -380 {
lab=2*GND,vdd,GND,vdd,2*GND}
N 620 -500 660 -500 {
lab=GND,15*GND}
N 620 -500 620 -360 {
lab=GND,15*GND}
N 520 -360 620 -360 {
lab=GND,15*GND}
N 640 -480 660 -480 {
lab=2*GND}
N 640 -480 640 -340 {
lab=2*GND}
N 520 -340 640 -340 {
lab=2*GND}
N 760 -820 760 -800 {
lab=#net5}
N 760 -900 760 -880 {
lab=#net5}
N 700 -920 700 -880 {
lab=#net4}
N 640 -940 640 -900 {
lab=#net3}
N 580 -960 580 -920 {
lab=#net2}
N 850 -900 850 -800 {
lab=#net5}
N 870 -920 870 -820 {
lab=#net4}
N 890 -940 890 -840 {
lab=#net3}
N 910 -960 910 -860 {
lab=#net2}
N 950 -820 950 -800 {
lab=GND}
N 950 -820 1010 -820 {
lab=GND}
N 1010 -820 1010 -800 {
lab=GND}
N 580 -920 580 -860 {
lab=#net2}
N 640 -900 640 -840 {
lab=#net3}
N 700 -880 700 -820 {
lab=#net4}
N 760 -880 760 -820 {
lab=#net5}
N 120 -640 120 -580 {
lab=vdd}
N 200 -640 200 -580 {
lab=rstb}
C {vsource.sym} 120 -510 0 0 {name=V1 value=3.3 savecurrent=false}
C {lab_pin.sym} 120 -680 1 0 {name=p7 sig_type=std_logic lab=vdd}
C {gnd.sym} 120 -440 0 0 {name=l8 lab=GND}
C {vsource.sym} 420 -480 0 0 {name=V2 value="pulse(0 3.3 1n 0.2n 0.2n 20.833333n 41.666666n)" savecurrent=false}
C {gnd.sym} 420 -450 0 0 {name=l9 lab=GND}
C {lab_pin.sym} 420 -540 2 0 {name=p8 sig_type=std_logic lab=clkin}
C {code.sym} 330 -770 0 0 {name=s1 only_toplevel=false value="
.include /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice cap_mim
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice mimcap_typical
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice moscap_typical
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice res_typical
.option temp=25
* .ic V(vctrl_unfilt)=0 V(vctrl)=0


.control
save all
tran 20p 80u
run

plot avg(i(VDD_DIV)) avg(i(VDD_VCO)) avg(i(VDD_CP)) avg(i(VDD_PLL))
let idd_tot = i(VDD_DIV) + i(VDD_VCO) + i(VDD_CP) + i(VDD_PLL)
plot idd_tot avg(idd_tot)
plot v(clkin)
plot clkout clkout90
plot v(xpll.vco0)
plot xpll.refbuf xpll.fbbuf
plot vctrl xpll.vctrl
plot v(xpll.up) v(xpll.dn)
* plot v(x2.vrep) v(x2.vbiasp) v(x2.vdummy) v(vctrl_unfilt)
plot lock vctrl
 
meas tran tper_ref TRIG v(clkin) VAL=1.65 RISE=50 TARG v(clkin) VAL=1.65 RISE=51
meas tran tper_out TRIG v(clkout) VAL=1.65 TD=69.9u RISE=1 TARG v(clkout) VAL=1.65 TD=69.9u RISE=2

let fref_mhz = 1 / tper_ref / 1e6
let fout_mhz = 1 / tper_out / 1e6

echo REFCLK = $&fref_mhz MHz
echo FOUT = $&fout_mhz MHz

meas tran tper_out TRIG v(clkout) VAL=1.65 TD=69.99u RISE=1 TARG v(clkout) VAL=1.65 TD=69.99u RISE=2
let fout_mhz = 1 / tper_out / 1e6
echo FOUT2 = $&fout_mhz MHz

meas tran t1 WHEN v(clkout)=1.65 RISE=1 TD=77u
meas tran t2 WHEN v(clkout)=1.65 RISE=501 TD=77u
let f0 = 500 / (t2-t1)
echo f0 = $&f0

.endc
"}
C {vsource.sym} 200 -510 0 0 {name=V3 value="pulse(3.3 0 1n 0.2n 0.2n 6u 1)" savecurrent=false}
C {gnd.sym} 200 -440 0 0 {name=l19 lab=GND}
C {lab_pin.sym} 200 -700 1 0 {name=p22 sig_type=std_logic lab=rstb}
C {lab_pin.sym} 520 -340 0 0 {name=p33 sig_type=std_logic lab=2*GND}
C {isource.sym} 950 -750 0 0 {name=I4 value=1u}
C {lab_pin.sym} 1120 -520 0 1 {name=p40 sig_type=std_logic lab=lock}
C {lab_pin.sym} 1240 -500 2 0 {name=p41 sig_type=std_logic lab=vctrl}
C {lab_pin.sym} 1120 -580 2 0 {name=p51 sig_type=std_logic lab=clkout}
C {gf180mcu_tjd_ip_rofncppll__vlog_dsm.sym} 890 -590 0 0 {name=xpll}
C {capa.sym} 1220 -430 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 1220 -400 0 0 {name=l1 lab=GND}
C {vsource.sym} 580 -770 0 0 {name=VDD_DIV value=3.3 savecurrent=false}
C {gnd.sym} 580 -740 0 0 {name=l2 lab=GND}
C {vsource.sym} 640 -770 0 0 {name=VDD_VCO value=3.3 savecurrent=false}
C {gnd.sym} 640 -740 0 0 {name=l3 lab=GND}
C {vsource.sym} 700 -770 0 0 {name=VDD_CP value=3.3 savecurrent=false}
C {gnd.sym} 700 -740 0 0 {name=l4 lab=GND}
C {vsource.sym} 760 -770 0 0 {name=VDD_PLL value=3.3 savecurrent=false}
C {gnd.sym} 760 -740 0 0 {name=l5 lab=GND}
C {gnd.sym} 910 -410 0 0 {name=l6 lab=GND}
C {lab_pin.sym} 1120 -560 2 0 {name=p1 sig_type=std_logic lab=clkout90}
C {lab_pin.sym} 660 -580 2 1 {name=p2 sig_type=std_logic lab=rstb}
C {lab_pin.sym} 520 -380 0 0 {name=p5 sig_type=std_logic lab=2*GND,vdd,GND,vdd,2*GND}
C {lab_pin.sym} 520 -360 0 0 {name=p3 sig_type=std_logic lab=GND,15*GND}
C {gnd.sym} 1010 -800 0 0 {name=l7 lab=GND}
