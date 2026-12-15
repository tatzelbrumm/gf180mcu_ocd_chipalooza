v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -20 -300 -20 -260 {
lab=clkin}
N -20 -260 -20 -220 {
lab=clkin}
N -20 -500 -20 -460 {
lab=vdd}
N -20 -400 -20 -360 {
lab=GND}
N -260 -180 -260 -140 {
lab=rstb}
N -260 -140 -260 -100 {
lab=rstb}
N 500 -300 560 -300 {
lab=clkout}
N 560 -300 600 -300 {
lab=clkout}
N -20 -300 200 -300 {
lab=clkin}
N 160 -280 200 -280 {
lab=rstb}
N 160 -260 200 -260 {
lab=fbdiv[6..0]}
N 430 -190 430 -140 {
lab=GND}
N 430 -380 430 -330 {
lab=vdd}
N 580 50 640 50 {
lab=fbdiv[6..0]}
C {vsource.sym} -20 -190 0 0 {name=V2 value="pulse(0 3.3 10n 0.02n 0.02n 1n 2n)" savecurrent=false}
C {gnd.sym} -20 -160 0 0 {name=l9 lab=GND}
C {vsource.sym} -20 -430 0 0 {name=V1 value=3.3 savecurrent=false}
C {lab_pin.sym} -20 -500 1 0 {name=p7 sig_type=std_logic lab=vdd}
C {gnd.sym} -20 -360 0 0 {name=l8 lab=GND}
C {lab_wire.sym} 100 -300 0 0 {name=p6 sig_type=std_logic lab=clkin}
C {lab_wire.sym} 560 -300 0 0 {name=p11 sig_type=std_logic lab=clkout}
C {code.sym} 910 -650 0 0 {name=s1 only_toplevel=false value="
.include /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.option temp=25
.ic v(vctrl_unfilt) = 1.3
.ic v(vctrlfb) = 1.3
.param VCC=3.3

.control
save all
tran 50p 5u
run
plot i(V1)
let clkin = v(clkin)
let clkout_plus_3p4 = v(clkout) + 3.4
plot clkin clkout_plus_3p4
plot fbdiv0 fbdiv1+4 fbdiv2+8 fbdiv3+12 fbdiv4+16 fbdiv5+20 fbdiv6+24

.endc
"}
C {vsource.sym} -260 -70 0 0 {name=V3 value="pulse(3.3 0 1n 0.05n 0.05n 100n 1)" savecurrent=false}
C {gnd.sym} -260 -40 0 0 {name=l6 lab=GND}
C {lab_pin.sym} -260 -180 1 0 {name=p13 sig_type=std_logic lab=rstb}
C {lab_pin.sym} 160 -280 0 0 {name=p1 sig_type=std_logic lab=rstb}
C {lab_pin.sym} 160 -260 0 0 {name=p2 sig_type=std_logic lab=fbdiv[6..0]}
C {mmd.sym} 350 -260 0 0 {name=x1}
C {lab_pin.sym} 430 -380 1 0 {name=p14 sig_type=std_logic lab=vdd}
C {gnd.sym} 430 -140 0 0 {name=l11 lab=GND}
C {mash_1_1_dsm_vlog.sym} 430 80 0 0 {name=a1 model=dut
device_model=".model dut d_cosim simulation=\\"ivlng\\" sim_args=[\\"mash_1_1_dsm\\"]"}
C {lab_pin.sym} 640 50 0 1 {name=p20 sig_type=std_logic lab=fbdiv[6..0]}
C {lab_pin.sym} 280 50 2 1 {name=p31 sig_type=std_logic lab=clkout}
C {lab_pin.sym} 280 70 2 1 {name=p32 sig_type=std_logic lab=rstb}
C {lab_pin.sym} 280 90 0 0 {name=p5 sig_type=std_logic lab=GND,5*vdd,GND}
C {lab_pin.sym} 280 110 0 0 {name=p8 sig_type=std_logic lab=vdd,5*vdd,2*GND,2*vdd,2*GND,2*vdd,GND,vdd}
