v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 260 -420 500 -420 {lab=out}
N 160 -360 500 -360 {lab=cal_out}
N 260 -240 280 -240 {lab=out}
N 260 -420 260 -240 {lab=out}
N 160 -420 260 -420 {lab=out}
N 260 -200 280 -200 {lab=DVSS}
N 260 -200 260 -160 {lab=DVSS}
N -160 -160 260 -160 {lab=DVSS}
N -160 -200 -160 -160 {lab=DVSS}
N -160 -200 -140 -200 {lab=DVSS}
N -160 -480 -140 -480 {lab=DVDD}
N -160 -460 -140 -460 {lab=DVDD}
N -160 -480 -160 -460 {lab=DVDD}
N -280 -480 -160 -480 {lab=DVDD}
N -280 -420 -140 -420 {lab=d}
N -280 -400 -140 -400 {lab=oe}
N -280 -300 -140 -300 {lab=trim3}
N -280 -280 -140 -280 {lab=trim2}
N -280 -260 -140 -260 {lab=trim1}
N -280 -240 -140 -240 {lab=trim0}
N -280 -160 -160 -160 {lab=DVSS}
N -280 -360 -140 -360 {lab=cal_d}
N -280 -340 -140 -340 {lab=cal_oe}
C {devices/title.sym} -430 120 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/ipin.sym} -280 -160 0 0 {name=p1 lab=DVSS sim_pinnumber=1}
C {devices/ipin.sym} -280 -480 0 0 {name=p3 lab=DVDD sim_pinnumber=2}
C {devices/opin.sym} 500 -420 0 0 {name=p2 lab=out sim_pinnumber=12}
C {devices/ipin.sym} -280 -400 0 0 {name=p5 lab=oe sim_pinnumber=5}
C {devices/ipin.sym} -280 -420 0 0 {name=p6 lab=d sim_pinnumber=4}
C {devices/ipin.sym} -280 -360 0 0 {name=p7 lab=cal_d sim_pinnumber=6}
C {devices/ipin.sym} -280 -340 0 0 {name=p8 lab=cal_oe sim_pinnumber=7}
C {devices/ipin.sym} -280 -240 0 0 {name=p9 lab=trim0 sim_pinnumber=8}
C {devices/opin.sym} 500 -360 0 0 {name=p13 lab=cal_out  sim_pinnumber=13}
C {devices/ipin.sym} -280 -260 0 0 {name=p10 lab=trim1 sim_pinnumber=9}
C {devices/ipin.sym} -280 -280 0 0 {name=p46 lab=trim2 sim_pinnumber=10}
C {devices/ipin.sym} -280 -300 0 0 {name=p49 lab=trim3 sim_pinnumber=11}
C {prot/prot_esd.sym} 360 -220 0 0 {name=x1}
C {fstx/fstx_top.sym} 10 -350 0 0 {name=x2}
