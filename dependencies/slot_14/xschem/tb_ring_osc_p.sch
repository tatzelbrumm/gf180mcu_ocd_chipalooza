v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
T {- 8-stage ring oscillator
- Positive Kvco - very high!
- Can oscillate from ~800 MHz to 100 MHz at SS-110C
- ~15mA current draw at 900MHz

TODO:
 - Resize devices to lower current while meeting frequency range.
 - increase gain of rep bias feedback loop
 - lower w/l for nmos load, results in very high Kvco} -340 -940 0 0 0.4 0.4 {}
N -620 -380 -620 -280 {
lab=vdd}
N -620 -680 -40 -680 {
lab=vdd}
N -620 -680 -620 -380 {
lab=vdd}
N -400 -360 -360 -360 {
lab=vdd}
N -400 -680 -400 -360 {
lab=vdd}
N -400 -320 -360 -320 {
lab=GND}
N -440 -320 -440 -190 {
lab=GND}
N -520 -340 -360 -340 {
lab=ctrl}
N -520 -340 -520 -300 {
lab=ctrl}
N -60 -360 70 -360 {
lab=outi_p}
N -60 -340 70 -340 {
lab=outi_m}
N -440 -320 -400 -320 {
lab=GND}
N -380 -300 -360 -300 {
lab=#net1}
N -380 -300 -380 -240 {
lab=#net1}
N -60 -320 20 -320 {
lab=outq_p}
N -60 -300 20 -300 {
lab=outq_m}
N -180 140 -180 240 {
lab=vddbuf}
N -180 -160 -180 140 {
lab=vddbuf}
N 280 -370 320 -370 {
lab=clk0}
N 280 -250 320 -250 {
lab=clk90}
N 280 -120 320 -120 {
lab=clk180}
N 280 0 320 0 {
lab=clk270}
C {vsource.sym} -620 -250 0 0 {name=V1 value=3.3 savecurrent=false}
C {gnd.sym} -620 -220 0 0 {name=l2 lab=GND}
C {code.sym} 90 -650 0 0 {name=s1 only_toplevel=false value="
.include /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/design.ngspice
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice cap_mim
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice mimcap_typical
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice moscap_typical
.lib /usr/local/share/pdk/gf180mcuD/libs.tech/ngspice/sm141064.ngspice res_typical
.option temp=25

.tran 50p 200n 

.control
save all

let vc = 1.35
set vctrl_step = 0.15
set vctrl_numsteps = 1
let loopindex = 0
let freq_list = vector($vctrl_numsteps)
let vctrl_list = vector($vctrl_numsteps)
let idd_list = vector($vctrl_numsteps)

dowhile loopindex < $vctrl_numsteps
  alter V2 = $&vc
  echo $&loopindex
  echo $&vc
  tran 20p 140n
  let avg_idd = -1*avg(i(V1))
  meas tran tstart when vout_cmos=1.65 TD=100n RISE=1
  meas tran tend when vout_cmos=1.65 TD=100n RISE=2
  meas tran icc find avg_idd AT=130n
  let freq = 1 / ($&tend - $&tstart)
  echo $&freq
  let freq_list[$&loopindex] = freq
  let vctrl_list[$&loopindex] = vc
  let idd_list[$&loopindex] = icc
  let vc = vc + $vctrl_step
  let loopindex = loopindex + 1
end

plot freq_list vs vctrl_list
plot idd_list vs vctrl_list
plot outi_p outi_m outq_p outq_m
plot clk0 clk90 clk180 clk270
plot i(V1) avg(i(V1)) avg(i(V3))
.endc
"}
C {ring_osc.sym} -210 -340 0 0 {name=x1}
C {gnd.sym} -440 -190 0 0 {name=l1 lab=GND}
C {vsource.sym} -520 -270 0 0 {name=V2 value=0.8 savecurrent=false}
C {gnd.sym} -520 -240 0 0 {name=l3 lab=GND}
C {lab_wire.sym} 60 -360 0 0 {name=p1 sig_type=std_logic lab=outi_p}
C {lab_wire.sym} 60 -340 0 0 {name=p2 sig_type=std_logic lab=outi_m}
C {lab_wire.sym} -450 -340 0 0 {name=p3 sig_type=std_logic lab=ctrl}
C {noconn.sym} 70 -360 0 1 {name=l12}
C {lab_pin.sym} -620 -660 0 0 {name=p4 sig_type=std_logic lab=vdd}
C {noconn.sym} 70 -340 0 1 {name=l6}
C {isource.sym} -380 -210 0 0 {name=I0 value=20u}
C {gnd.sym} -380 -180 0 0 {name=l7 lab=GND}
C {lab_pin.sym} 320 -370 2 0 {name=p12 sig_type=std_logic lab=clk0}
C {lab_wire.sym} 10 -320 0 0 {name=p13 sig_type=std_logic lab=outq_p}
C {lab_wire.sym} 10 -300 0 0 {name=p14 sig_type=std_logic lab=outq_m}
C {vsource.sym} -180 270 0 0 {name=V3 value=3.3 savecurrent=false}
C {gnd.sym} -180 300 0 0 {name=l8 lab=GND}
C {lab_pin.sym} -180 -140 0 0 {name=p15 sig_type=std_logic lab=vddbuf}
C {cml2cmos.sym} 180 -330 0 0 {name=x2}
C {cml2cmos.sym} 180 -210 0 0 {name=x3}
C {lab_pin.sym} 220 -410 0 0 {name=p5 sig_type=std_logic lab=vddbuf}
C {lab_pin.sym} 220 -290 0 0 {name=p6 sig_type=std_logic lab=vddbuf}
C {gnd.sym} 220 -330 0 0 {name=l4 lab=GND}
C {gnd.sym} 220 -210 0 0 {name=l5 lab=GND}
C {lab_pin.sym} 180 -380 0 0 {name=p7 sig_type=std_logic lab=outi_p}
C {lab_pin.sym} 180 -360 0 0 {name=p9 sig_type=std_logic lab=outi_m}
C {lab_pin.sym} 180 -260 0 0 {name=p10 sig_type=std_logic lab=outq_p}
C {lab_pin.sym} 180 -240 0 0 {name=p11 sig_type=std_logic lab=outq_m}
C {cml2cmos.sym} 180 -80 0 0 {name=x4}
C {cml2cmos.sym} 180 40 0 0 {name=x5}
C {lab_pin.sym} 220 -160 0 0 {name=p16 sig_type=std_logic lab=vddbuf}
C {lab_pin.sym} 220 -40 0 0 {name=p17 sig_type=std_logic lab=vddbuf}
C {gnd.sym} 220 -80 0 0 {name=l9 lab=GND}
C {gnd.sym} 220 40 0 0 {name=l10 lab=GND}
C {lab_pin.sym} 180 -110 0 0 {name=p18 sig_type=std_logic lab=outi_p}
C {lab_pin.sym} 180 -130 0 0 {name=p19 sig_type=std_logic lab=outi_m}
C {lab_pin.sym} 180 10 0 0 {name=p20 sig_type=std_logic lab=outq_p}
C {lab_pin.sym} 180 -10 0 0 {name=p21 sig_type=std_logic lab=outq_m}
C {lab_pin.sym} 320 -250 2 0 {name=p22 sig_type=std_logic lab=clk90}
C {lab_pin.sym} 320 -120 2 0 {name=p23 sig_type=std_logic lab=clk180}
C {lab_pin.sym} 320 0 2 0 {name=p24 sig_type=std_logic lab=clk270}
