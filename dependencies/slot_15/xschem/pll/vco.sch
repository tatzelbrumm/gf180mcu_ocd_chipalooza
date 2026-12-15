v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -710 20 -710 40 {lab=VDD}
N -710 40 -690 40 {lab=VDD}
N -710 120 -710 140 {lab=GND}
N -710 120 -690 120 {lab=GND}
N -330 20 -330 40 {lab=VDD}
N -330 40 -310 40 {lab=VDD}
N -330 120 -330 140 {lab=GND}
N -330 120 -310 120 {lab=GND}
N 50 20 50 40 {lab=VDD}
N 50 40 70 40 {lab=VDD}
N 50 120 50 140 {lab=GND}
N 50 120 70 120 {lab=GND}
N 430 20 430 40 {lab=VDD}
N 430 40 450 40 {lab=VDD}
N 430 120 430 140 {lab=GND}
N 430 120 450 120 {lab=GND}
N 220 -310 220 -290 {lab=VDD}
N 220 -290 240 -290 {lab=VDD}
N 220 -230 220 -210 {lab=GND}
N 220 -230 240 -230 {lab=GND}
N 190 -270 240 -270 {lab=s2_p}
N 190 -250 240 -250 {lab=s2_n}
N 440 -270 470 -270 {lab=out_90}
N 440 -250 470 -250 {lab=out_270}
N 220 -490 220 -470 {lab=VDD}
N 220 -470 240 -470 {lab=VDD}
N 220 -410 220 -390 {lab=GND}
N 220 -410 240 -410 {lab=GND}
N 190 -450 240 -450 {lab=s0_p}
N 190 -430 240 -430 {lab=s0_n}
N 440 -450 470 -450 {lab=out_0}
N 440 -430 470 -430 {lab=out_180}
N -390 60 -310 60 {lab=s1_p}
N -390 100 -310 100 {lab=s1_n}
N -350 80 -310 80 {lab=bias}
N -350 -40 -350 80 {lab=bias}
N -10 60 70 60 {lab=s2_p}
N -10 100 70 100 {lab=s2_n}
N 30 80 70 80 {lab=bias}
N 30 -40 30 80 {lab=bias}
N 370 60 450 60 {lab=s3_p}
N 370 100 450 100 {lab=s3_n}
N 410 80 450 80 {lab=bias}
N 410 -40 410 80 {lab=bias}
N 750 60 830 60 {lab=s0_n}
N 750 100 790 100 {lab=s0_p}
N -770 100 -690 100 {lab=s0_n}
N -730 80 -690 80 {lab=bias}
N -730 -40 -730 80 {lab=bias}
N -770 100 -770 200 {lab=s0_n}
N -770 200 830 200 {lab=s0_n}
N 830 60 830 200 {lab=s0_n}
N -810 60 -690 60 {lab=s0_p}
N -810 60 -810 240 {lab=s0_p}
N 790 100 790 240 {lab=s0_p}
N -810 240 790 240 {lab=s0_p}
N 30 -40 410 -40 {lab=bias}
N -500 -420 -500 -400 {lab=VDD}
N -520 -400 -500 -400 {lab=VDD}
N -520 -340 -500 -340 {lab=GND}
N -500 -340 -500 -320 {lab=GND}
N -100 -370 -60 -370 {lab=bias}
N -420 -400 -400 -400 {lab=VDD}
N -420 -420 -420 -400 {lab=VDD}
N -520 -360 -400 -360 {lab=ctrl}
N -420 -340 -420 -320 {lab=GND}
N -420 -340 -400 -340 {lab=GND}
N -520 -380 -400 -380 {lab=ibias_shift}
N -730 -40 -350 -40 {lab=bias}
N -350 -40 30 -40 {lab=bias}
N -870 -40 -730 -40 {lab=bias}
C {pll/vco_dly.sym} -540 80 0 0 {name=x1}
C {vdd_loc.sym} -710 20 0 0 {name=l4 lab=VDD}
C {gnd_loc.sym} -710 140 0 0 {name=l7 lab=GND}
C {pll/vco_dly.sym} -160 80 0 0 {name=x2}
C {vdd_loc.sym} -330 20 0 0 {name=l8 lab=VDD}
C {gnd_loc.sym} -330 140 0 0 {name=l10 lab=GND}
C {pll/vco_dly.sym} 220 80 0 0 {name=x3}
C {vdd_loc.sym} 50 20 0 0 {name=l11 lab=VDD}
C {gnd_loc.sym} 50 140 0 0 {name=l13 lab=GND}
C {pll/vco_dly.sym} 600 80 0 0 {name=x4}
C {vdd_loc.sym} 430 20 0 0 {name=l14 lab=VDD}
C {gnd_loc.sym} 430 140 0 0 {name=l16 lab=GND}
C {devices/lab_wire.sym} 760 60 0 1 {name=p5 sig_type=std_logic lab=s0_n}
C {devices/lab_wire.sym} 760 100 0 1 {name=p6 sig_type=std_logic lab=s0_p
}
C {devices/lab_wire.sym} -770 60 0 1 {name=p7 sig_type=std_logic lab=s0_p
}
C {devices/lab_wire.sym} -770 100 0 1 {name=p8 sig_type=std_logic lab=s0_n
}
C {devices/lab_wire.sym} -390 60 0 1 {name=p9 sig_type=std_logic lab=s1_p
}
C {devices/lab_wire.sym} -390 100 0 1 {name=p10 sig_type=std_logic lab=s1_n
}
C {devices/lab_wire.sym} -10 60 0 1 {name=p11 sig_type=std_logic lab=s2_p
}
C {devices/lab_wire.sym} -10 100 0 1 {name=p12 sig_type=std_logic lab=s2_n
}
C {devices/lab_wire.sym} 390 60 0 1 {name=p13 sig_type=std_logic lab=s3_p
}
C {devices/lab_wire.sym} 390 100 0 1 {name=p14 sig_type=std_logic lab=s3_n
}
C {devices/lab_wire.sym} -60 -370 0 1 {name=p15 sig_type=std_logic lab=bias}
C {pll/vco_out_p.sym} 340 -260 0 0 {name=x5 nf_buf=4}
C {vdd_loc.sym} 220 -310 0 0 {name=l39 lab=VDD}
C {gnd_loc.sym} 220 -210 0 0 {name=l40 lab=GND}
C {devices/lab_wire.sym} 190 -270 0 0 {name=p34 sig_type=std_logic lab=s2_p
}
C {devices/lab_wire.sym} 190 -250 0 0 {name=p35 sig_type=std_logic lab=s2_n
}
C {pll/vco_out_p.sym} 340 -440 0 0 {name=x6 nf_buf=4}
C {vdd_loc.sym} 220 -490 0 0 {name=l5 lab=VDD}
C {gnd_loc.sym} 220 -390 0 0 {name=l6 lab=GND}
C {devices/lab_wire.sym} 190 -450 0 0 {name=p18 sig_type=std_logic lab=s0_p
}
C {devices/lab_wire.sym} 190 -430 0 0 {name=p19 sig_type=std_logic lab=s0_n
}
C {devices/ipin.sym} -520 -400 0 0 {name=p1 lab=VDD sim_pinnumber=2
}
C {devices/ipin.sym} -520 -340 0 0 {name=p2 lab=GND sim_pinnumber=1}
C {gnd_loc.sym} -500 -320 0 1 {name=l2 lab=GND}
C {vdd_loc.sym} -500 -420 0 0 {name=l3 lab=VDD}
C {devices/lab_wire.sym} -870 -40 0 1 {name=p4 sig_type=std_logic lab=bias}
C {devices/opin.sym} 470 -450 2 1 {name=p20 lab=out_0 sim_pinnumber=5}
C {devices/opin.sym} 470 -430 2 1 {name=p16 lab=out_180 sim_pinnumber=7}
C {devices/opin.sym} 470 -270 2 1 {name=p17 lab=out_90 sim_pinnumber=6}
C {devices/opin.sym} 470 -250 2 1 {name=p21 lab=out_270 sim_pinnumber=8}
C {devices/title.sym} -440 350 0 0 {name=l1 author="Sylvain Munaut"}
C {pll/vco_ctrl.sym} -250 -370 0 0 {name=x7}
C {devices/ipin.sym} -520 -360 0 0 {name=p3 lab=ctrl sim_pinnumber=3
}
C {vdd_loc.sym} -420 -420 0 0 {name=l9 lab=VDD}
C {gnd_loc.sym} -420 -320 0 1 {name=l12 lab=GND}
C {devices/ipin.sym} -520 -380 0 0 {name=p22 lab=ibias_shift sim_pinnumber=4
}
