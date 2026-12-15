v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -740 -180 -740 -160 {lab=VDD}
N -760 -160 -740 -160 {lab=VDD}
N -760 -80 -740 -80 {lab=GND}
N -740 -80 -740 -60 {lab=GND}
N -660 -100 -660 -80 {lab=GND}
N -660 -100 -640 -100 {lab=GND}
N -660 -160 -640 -160 {lab=VDD}
N -660 -180 -660 -160 {lab=VDD}
N -700 -140 -640 -140 {lab=#net1}
N -700 -240 -700 -140 {lab=#net1}
N -700 -240 -380 -240 {lab=#net1}
N -380 -240 -380 -140 {lab=#net1}
N -400 -140 -380 -140 {lab=#net1}
N -700 -120 -640 -120 {lab=clk_in}
N -300 -100 -300 -80 {lab=GND}
N -300 -100 -280 -100 {lab=GND}
N -300 -160 -280 -160 {lab=VDD}
N -300 -180 -300 -160 {lab=VDD}
N -340 -140 -280 -140 {lab=#net2}
N -340 -240 -340 -140 {lab=#net2}
N -340 -240 -20 -240 {lab=#net2}
N -20 -240 -20 -140 {lab=#net2}
N -40 -140 -20 -140 {lab=#net2}
N -400 -120 -280 -120 {lab=#net3}
N 60 -100 60 -80 {lab=GND}
N 60 -100 80 -100 {lab=GND}
N 60 -160 80 -160 {lab=VDD}
N 60 -180 60 -160 {lab=VDD}
N 20 -140 80 -140 {lab=#net4}
N 20 -240 20 -140 {lab=#net4}
N 20 -240 340 -240 {lab=#net4}
N 340 -240 340 -140 {lab=#net4}
N 320 -140 340 -140 {lab=#net4}
N -40 -120 80 -120 {lab=#net5}
N 420 -100 420 -80 {lab=GND}
N 420 -100 440 -100 {lab=GND}
N 420 -160 440 -160 {lab=VDD}
N 420 -180 420 -160 {lab=VDD}
N 320 -120 360 -120 {lab=#net6}
N 360 -140 360 -120 {lab=#net6}
N 360 -140 440 -140 {lab=#net6}
N 380 -120 440 -120 {lab=clk_in}
N 380 -120 380 -40 {lab=clk_in}
N -700 -40 380 -40 {lab=clk_in}
N -700 -120 -700 -40 {lab=clk_in}
N -760 -120 -700 -120 {lab=clk_in}
N 680 -120 720 -120 {lab=clk_out}
C {devices/title.sym} -480 70 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/ipin.sym} -760 -160 0 0 {name=p1 lab=VDD sim_pinnumber=2
}
C {devices/ipin.sym} -760 -80 0 0 {name=p4 lab=GND sim_pinnumber=1}
C {gnd_loc.sym} -740 -60 0 1 {name=l2 lab=GND}
C {vdd_loc.sym} -660 -180 0 0 {name=l3 lab=VDD}
C {devices/ipin.sym} -760 -120 0 0 {name=p5 lab=clk_in sim_pinnumber=3
}
C {devices/opin.sym} 720 -120 2 1 {name=p17 lab=clk_out sim_pinnumber=4}
C {pll/ff_tspc.sym} -520 -130 0 0 {name=x1}
C {vdd_loc.sym} -740 -180 0 0 {name=l4 lab=VDD}
C {gnd_loc.sym} -660 -80 0 1 {name=l5 lab=GND}
C {vdd_loc.sym} -300 -180 0 0 {name=l6 lab=VDD}
C {pll/ff_tspc.sym} -160 -130 0 0 {name=x2}
C {gnd_loc.sym} -300 -80 0 1 {name=l7 lab=GND}
C {vdd_loc.sym} 60 -180 0 0 {name=l8 lab=VDD}
C {pll/ff_tspc.sym} 200 -130 0 0 {name=x3}
C {gnd_loc.sym} 60 -80 0 1 {name=l9 lab=GND}
C {pll/ff_tspc.sym} 560 -130 0 0 {name=x4}
C {gnd_loc.sym} 420 -80 0 1 {name=l10 lab=GND}
C {vdd_loc.sym} 420 -180 0 0 {name=l11 lab=VDD}
