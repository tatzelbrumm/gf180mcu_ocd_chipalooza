v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -250 -610 -250 -590 {lab=VDD}
N -270 -590 -250 -590 {lab=VDD}
N -270 -510 -250 -510 {lab=GND}
N -250 -510 -250 -490 {lab=GND}
N 760 -170 800 -170 {lab=out_0}
N 760 -150 800 -150 {lab=out_90}
N 760 -130 800 -130 {lab=out_180}
N 760 -110 800 -110 {lab=out_270}
N 440 -170 460 -170 {lab=VDD}
N 440 -190 440 -170 {lab=VDD}
N 440 -110 460 -110 {lab=GND}
N 440 -110 440 -90 {lab=GND}
N 420 -390 460 -390 {lab=#net1}
N 420 -390 420 -310 {lab=#net1}
N 420 -310 520 -310 {lab=#net1}
N 600 -310 680 -310 {lab=#net2}
N 680 -370 680 -310 {lab=#net2}
N 640 -370 680 -370 {lab=#net2}
N 120 -390 160 -390 {lab=clk_div}
N 120 -390 120 -310 {lab=clk_div}
N 120 -310 220 -310 {lab=clk_div}
N 300 -310 380 -310 {lab=#net3}
N 380 -370 380 -310 {lab=#net3}
N 340 -370 380 -370 {lab=#net3}
N 340 -390 420 -390 {lab=#net1}
N 640 -390 780 -390 {lab=out_0}
N -380 -340 -380 -320 {lab=VDD}
N 60 -70 80 -70 {lab=GND}
N 60 -70 60 -50 {lab=GND}
N -20 -130 80 -130 {lab=cp_out}
N -340 -20 -320 -20 {lab=GND}
N -340 -20 -340 0 {lab=GND}
N -340 -40 -340 -20 {lab=GND}
N -340 -40 -320 -40 {lab=GND}
N -340 -60 -320 -60 {lab=GND}
N -340 -260 -340 -240 {lab=VDD}
N -340 -240 -320 -240 {lab=VDD}
N -380 -220 -320 -220 {lab=#net4}
N -380 -260 -380 -220 {lab=#net4}
N -340 -60 -340 -40 {lab=GND}
N -480 -140 -320 -140 {lab=dn_p}
N -480 -80 -440 -80 {lab=lock_raw}
N -800 -60 -800 -40 {lab=GND}
N -800 -60 -780 -60 {lab=GND}
N -800 -80 -800 -60 {lab=GND}
N -800 -80 -780 -80 {lab=GND}
N -800 -220 -780 -220 {lab=VDD}
N -800 -240 -800 -220 {lab=VDD}
N -880 -390 120 -390 {lab=clk_div}
N -880 -390 -880 -160 {lab=clk_div}
N -880 -160 -780 -160 {lab=clk_div}
N -920 -180 -780 -180 {lab=ref}
N -800 -120 -800 -80 {lab=GND}
N -800 -120 -780 -120 {lab=GND}
N -800 -100 -780 -100 {lab=GND}
N -480 -120 -320 -120 {lab=dn_n}
N -340 -80 -320 -80 {lab=VDD}
N -340 -240 -340 -80 {lab=VDD}
N -480 -180 -410 -180 {lab=up_n}
N -410 -180 -390 -160 {lab=up_n}
N -390 -160 -320 -160 {lab=up_n}
N -480 -200 -400 -200 {lab=up_p}
N -400 -200 -380 -180 {lab=up_p}
N -380 -180 -320 -180 {lab=up_p}
N 380 -130 460 -130 {lab=vco_ctrl}
N 400 -150 460 -150 {lab=#net5}
N 330 -220 400 -150 {lab=#net5}
N -20 -220 330 -220 {lab=#net5}
N 780 -390 780 -170 {lab=out_0}
C {devices/title.sym} -440 100 0 0 {name=l1 author="Sylvain Munaut"}
C {pll_filter.sym} 230 -100 0 0 {name=x1}
C {vco.sym} 610 -140 0 0 {name=x2}
C {devices/ipin.sym} -270 -590 0 0 {name=p1 lab=VDD sim_pinnumber=2
}
C {devices/ipin.sym} -270 -510 0 0 {name=p2 lab=GND sim_pinnumber=1}
C {gnd_loc.sym} -250 -490 0 0 {name=l2 lab=GND}
C {vdd_loc.sym} -250 -610 0 0 {name=l3 lab=VDD}
C {devices/opin.sym} 800 -170 2 1 {name=p20 lab=out_0 sim_pinnumber=4}
C {devices/opin.sym} 800 -130 2 1 {name=p16 lab=out_180 sim_pinnumber=6}
C {devices/opin.sym} 800 -150 2 1 {name=p17 lab=out_90 sim_pinnumber=5}
C {devices/opin.sym} 800 -110 2 1 {name=p21 lab=out_270 sim_pinnumber=7}
C {vdd_loc.sym} 440 -190 0 0 {name=l4 lab=VDD}
C {gnd_loc.sym} 440 -90 0 1 {name=l5 lab=GND}
C {logic/dffq_4.sym} 550 -380 0 1 {name=x3 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__}
C {logic/inv_4.sym} 560 -310 0 0 {name=x4 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__ }
C {logic/dffq_4.sym} 250 -380 0 1 {name=x5 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__}
C {logic/inv_4.sym} 260 -310 0 0 {name=x6 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__ }
C {devices/lab_wire.sym} 120 -390 0 0 {name=p3 sig_type=std_logic lab=clk_div
}
C {vdd_loc.sym} -380 -340 0 1 {name=l20 lab=VDD}
C {devices/isource.sym} -380 -290 0 1 {name=I0 value=10u}
C {devices/lab_wire.sym} 50 -130 0 0 {name=p5 sig_type=std_logic lab=cp_out

}
C {gnd_loc.sym} 60 -50 0 1 {name=l8 lab=GND}
C {devices/lab_wire.sym} 390 -130 2 0 {name=p6 sig_type=std_logic lab=vco_ctrl

}
C {pll_cp.sym} -170 -130 0 0 {name=x13}
C {gnd_loc.sym} -340 0 0 1 {name=l6 lab=GND}
C {vdd_loc.sym} -340 -260 0 0 {name=l7 lab=VDD}
C {devices/lab_wire.sym} -470 -180 0 1 {name=p14 sig_type=std_logic lab=up_n

}
C {devices/lab_wire.sym} -470 -140 0 1 {name=p15 sig_type=std_logic lab=dn_p

}
C {pll_pfd.sym} -630 -140 0 0 {name=x7}
C {devices/lab_wire.sym} -470 -80 0 1 {name=p4 sig_type=std_logic lab=lock_raw

}
C {gnd_loc.sym} -800 -40 0 1 {name=l9 lab=GND}
C {vdd_loc.sym} -800 -240 0 0 {name=l10 lab=VDD}
C {devices/ipin.sym} -920 -180 0 0 {name=p7 lab=ref sim_pinnumber=3}
C {devices/lab_wire.sym} -470 -120 0 1 {name=p8 sig_type=std_logic lab=dn_n

}
C {devices/lab_wire.sym} -470 -200 0 1 {name=p9 sig_type=std_logic lab=up_p

}
