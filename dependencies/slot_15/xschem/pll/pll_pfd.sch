v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -280 -380 -250 -380 {lab=#net1}
N -280 -260 -250 -260 {lab=#net1}
N -300 -400 -250 -400 {lab=#net2}
N -300 -280 -250 -280 {lab=#net2}
N -300 -400 -300 -280 {lab=#net2}
N -360 -420 -250 -420 {lab=clk_ref}
N -360 -300 -250 -300 {lab=clk_fb}
N -280 -380 -280 -260 {lab=#net1}
N -600 -340 -600 -320 {lab=VDD}
N -620 -320 -600 -320 {lab=VDD}
N -620 -240 -600 -240 {lab=GND}
N -600 -240 -600 -220 {lab=GND}
N -280 -170 -260 -170 {lab=#net1}
N -280 -260 -280 -170 {lab=#net1}
N -180 -170 -140 -170 {lab=rst}
N -360 -100 40 -100 {lab=ena_n}
N 40 -130 40 -100 {lab=ena_n}
N 20 -130 40 -130 {lab=ena_n}
N 20 -210 40 -210 {lab=pfd_dn}
N 40 -300 40 -210 {lab=pfd_dn}
N 20 -170 80 -170 {lab=pfd_up}
N 80 -280 80 -170 {lab=pfd_up}
N -70 -420 80 -420 {lab=pfd_up}
N -70 -300 40 -300 {lab=pfd_dn}
N -360 -60 120 -60 {lab=force_up}
N 120 -380 120 -60 {lab=force_up}
N -360 -20 160 -20 {lab=force_dn}
N 160 -260 160 -20 {lab=force_dn}
N -300 -480 -300 -400 {lab=#net2}
N -320 -480 -300 -480 {lab=#net2}
N 80 -420 240 -420 {lab=pfd_up}
N 120 -380 240 -380 {lab=force_up}
N 160 -260 240 -260 {lab=force_dn}
N 540 -300 580 -300 {lab=dn_p}
N 540 -280 580 -280 {lab=dn_n}
N 540 -420 580 -420 {lab=up_p}
N 540 -400 580 -400 {lab=up_n}
N 360 -540 580 -540 {lab=lock_raw}
N 40 -560 240 -560 {lab=pfd_dn}
N 80 -520 240 -520 {lab=pfd_up}
N 220 -240 220 -220 {lab=GND}
N 220 -360 240 -360 {lab=GND}
N 220 -240 240 -240 {lab=GND}
N 200 -320 240 -320 {lab=VDD}
N 200 -440 200 -320 {lab=VDD}
N 200 -440 240 -440 {lab=VDD}
N 40 -300 240 -300 {lab=pfd_dn}
N 80 -280 240 -280 {lab=pfd_up}
N 40 -400 240 -400 {lab=pfd_dn}
N 40 -400 40 -300 {lab=pfd_dn}
N 40 -560 40 -400 {lab=pfd_dn}
N 80 -520 80 -420 {lab=pfd_up}
N 220 -360 220 -240 {lab=GND}
N 200 -460 200 -440 {lab=VDD}
N 80 -420 80 -280 {lab=pfd_up}
C {devices/title.sym} -440 100 0 0 {name=l1 author="Sylvain Munaut"}
C {logic/dffrnq_2.sym} -160 -400 0 0 {name=x2 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__ }
C {logic/dffrnq_2.sym} -160 -280 0 0 {name=x3 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__ }
C {devices/lab_wire.sym} -50 -420 0 1 {name=p8 sig_type=std_logic lab=pfd_up

}
C {devices/lab_wire.sym} -50 -300 0 1 {name=p9 sig_type=std_logic lab=pfd_dn

}
C {devices/lab_wire.sym} -170 -170 0 1 {name=p10 sig_type=std_logic lab=rst

}
C {logic/dlya_2.sym} -220 -170 0 1 {name=x7 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__ }
C {devices/ipin.sym} -360 -420 0 0 {name=p11 lab=clk_ref sim_pinnumber=3
}
C {logic/xor2_2.sym} 300 -540 0 0 {name=x8 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__ }
C {devices/ipin.sym} -620 -320 0 0 {name=p1 lab=VDD sim_pinnumber=2
}
C {devices/ipin.sym} -620 -240 0 0 {name=p2 lab=GND sim_pinnumber=1}
C {gnd_loc.sym} -600 -220 0 0 {name=l2 lab=GND}
C {vdd_loc.sym} -600 -340 0 0 {name=l3 lab=VDD}
C {devices/ipin.sym} -360 -300 0 0 {name=p3 lab=clk_fb sim_pinnumber=4
}
C {devices/ipin.sym} -360 -100 0 0 {name=p4 lab=ena_n sim_pinnumber=5
}
C {devices/ipin.sym} -360 -60 0 0 {name=p5 lab=force_up sim_pinnumber=6
}
C {devices/ipin.sym} -360 -20 0 0 {name=p6 lab=force_dn sim_pinnumber=7
}
C {devices/opin.sym} 580 -420 2 1 {name=p20 lab=up_p sim_pinnumber=8}
C {devices/opin.sym} 580 -300 2 1 {name=p7 lab=dn_p sim_pinnumber=10}
C {logic/aoi21_2.sym} -60 -170 0 1 {name=x6 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__ }
C {devices/opin.sym} 580 -540 2 1 {name=p12 lab=lock_raw sim_pinnumber=5}
C {logic/tieh.sym} -380 -480 0 0 {name=x1 VDD=VDD VNW=VDD VPW=GND VSS=GND prefix=gf180mcu_fd_sc_mcu9t5v0__ }
C {pll/pll_pfd_out.sym} 390 -400 0 0 {name=x9}
C {pll/pll_pfd_out.sym} 390 -280 0 0 {name=x10}
C {devices/opin.sym} 580 -400 2 1 {name=p13 lab=up_n sim_pinnumber=9}
C {devices/opin.sym} 580 -280 2 1 {name=p14 lab=dn_n sim_pinnumber=10}
C {gnd_loc.sym} 220 -220 0 1 {name=l4 lab=GND}
C {vdd_loc.sym} 200 -460 0 0 {name=l5 lab=VDD}
