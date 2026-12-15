v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
T {NOTE: 0/90 quadrature phase not maintained after division.
The divider is placed after buf90 as a lazy way to match the 
0/90 clock delays in the /1 case only.} 2550 -990 0 0 0.2 0.2 {}
N 160 -680 200 -680 {
lab=refclk}
N 280 -680 320 -680 {
lab=#net1}
N 400 -680 520 -680 {
lab=refbuf}
N 820 -720 960 -720 {
lab=dnb}
N 820 -700 960 -700 {
lab=upb}
N 820 -680 960 -680 {
lab=dn}
N 820 -660 960 -660 {
lab=up}
N 880 -1040 960 -1040 {
lab=up}
N 900 -1020 960 -1020 {
lab=dn}
N 840 -1080 960 -1080 {
lab=#net2}
N 1260 -1080 1340 -1080 {
lab=lock}
N 2020 -710 2120 -710 {
lab=vco0}
N 2020 -690 2080 -690 {
lab=vco180}
N 2480 -870 2560 -870 {
lab=buf0}
N 1880 -410 2080 -410 {
lab=buf180}
N 1290 -640 1320 -640 {
lab=vctrlfb}
N 1260 -690 1320 -690 {
lab=cpout}
N 1150 -580 1150 -540 {
lab=vctrlfb}
N 1150 -540 1290 -540 {
lab=vctrlfb}
N 1290 -640 1290 -540 {
lab=vctrlfb}
N 1560 -690 1720 -690 {
lab=vctrl}
N 1890 -850 1930 -850 {
lab=vctrlbuf}
N 1750 -840 1770 -840 {
lab=vctrlbuf}
N 1750 -840 1750 -760 {
lab=vctrlbuf}
N 1750 -760 1910 -760 {
lab=vctrlbuf}
N 1910 -850 1910 -760 {
lab=vctrlbuf}
N 1710 -860 1770 -860 {
lab=vctrl}
N 1670 -860 1710 -860 {
lab=vctrl}
N 1930 -850 1990 -850 {
lab=vctrlbuf}
N 2860 -910 2900 -910 {
lab=clkout}
N 600 -410 640 -410 {
lab=#net3}
N 420 -660 520 -660 {
lab=fbbuf}
N 420 -660 420 -410 {
lab=fbbuf}
N 420 -410 520 -410 {
lab=fbbuf}
N 1180 -120 1300 -120 {
lab=NDIV[6..0]}
N 1180 -100 1300 -100 {
lab=FRACDIV[15..0]}
N 1920 -370 1920 -180 {
lab=fbdiv[6..0]}
N 1880 -370 1920 -370 {
lab=fbdiv[6..0]}
N 2520 -850 2560 -850 {
lab=OUTDIV[1:0]}
N 1180 -60 2340 -60 {
lab=OUTDIV[1:0]}
N 280 -880 360 -880 {
lab=iztat_1u0}
N 280 -880 280 -820 {
lab=iztat_1u0}
N 160 -820 280 -820 {
lab=iztat_1u0}
N 880 -1040 880 -660 {
lab=up}
N 720 -860 1090 -860 {
lab=#net4}
N 1090 -860 1090 -800 {
lab=#net4}
N 720 -880 1110 -880 {
lab=#net5}
N 1110 -880 1110 -800 {
lab=#net5}
N 720 -900 1130 -900 {
lab=#net6}
N 1130 -900 1130 -800 {
lab=#net6}
N 1670 -860 1670 -690 {
lab=vctrl}
N 900 -1020 900 -680 {
lab=dn}
N 1560 -840 1620 -840 {
lab=cpout}
N 1600 -160 1920 -160 {
lab=fbdiv[6..0]}
N 1920 -180 1920 -160 {
lab=fbdiv[6..0]}
N 1220 -410 1220 -160 {
lab=fbclk}
N 1220 -160 1300 -160 {
lab=fbclk}
N 1050 -580 1050 -560 {
lab=NDIV[6..3]}
N 1060 -410 1100 -410 {
lab=#net7}
N 720 -410 1060 -410 {
lab=#net7}
N 1180 -410 1220 -410 {
lab=fbclk}
N 1220 -410 1580 -410 {
lab=fbclk}
N 2120 -880 2120 -710 {
lab=vco0}
N 2120 -880 2200 -880 {
lab=vco0}
N 2120 -710 2120 -620 {
lab=vco0}
N 2120 -620 2200 -620 {
lab=vco0}
N 2080 -690 2130 -690 {
lab=vco180}
N 2130 -860 2130 -690 {
lab=vco180}
N 2130 -860 2200 -860 {
lab=vco180}
N 2130 -690 2130 -640 {
lab=vco180}
N 2130 -640 2200 -640 {
lab=vco180}
N 2020 -670 2140 -670 {
lab=vco90}
N 2140 -760 2140 -670 {
lab=vco90}
N 2140 -760 2200 -760 {
lab=vco90}
N 2140 -670 2140 -500 {
lab=vco90}
N 2140 -500 2200 -500 {
lab=vco90}
N 2020 -650 2150 -650 {
lab=vco270}
N 2150 -740 2150 -650 {
lab=vco270}
N 2150 -740 2200 -740 {
lab=vco270}
N 2150 -650 2150 -520 {
lab=vco270}
N 2150 -520 2200 -520 {
lab=vco270}
N 2300 -870 2380 -870 {
lab=buf0}
N 2300 -750 2380 -750 {
lab=buf90}
N 2300 -630 2380 -630 {
lab=buf180}
N 2300 -510 2380 -510 {
lab=buf270}
N 2480 -750 2560 -750 {
lab=buf90}
N 2860 -790 2900 -790 {
lab=clkout90}
N 2520 -730 2560 -730 {
lab=OUTDIV[1:0]}
N 2380 -870 2480 -870 {
lab=buf0}
N 2380 -750 2480 -750 {
lab=buf90}
N 2500 -850 2520 -850 {
lab=OUTDIV[1:0]}
N 2500 -850 2500 -410 {
lab=OUTDIV[1:0]}
N 2500 -730 2520 -730 {
lab=OUTDIV[1:0]}
N 720 -960 840 -960 {
lab=#net2}
N 840 -1080 840 -960 {
lab=#net2}
N 720 -940 1810 -940 {
lab=#net8}
N 1810 -940 1810 -900 {
lab=#net8}
N 720 -920 1640 -920 {
lab=#net9}
N 1640 -650 1720 -650 {
lab=#net9}
N 2380 -630 2420 -630 {
lab=buf180}
N 2420 -630 2420 -410 {
lab=buf180}
N 2080 -410 2420 -410 {
lab=buf180}
N 2500 -410 2500 -60 {
lab=OUTDIV[1:0]}
N 2340 -60 2500 -60 {
lab=OUTDIV[1:0]}
N 1640 -920 1640 -650 {
lab=#net9}
N 1620 -840 1620 -780 {
lab=cpout}
N 1300 -780 1620 -780 {
lab=cpout}
N 1300 -780 1300 -690 {
lab=cpout}
C {inv.sym} 160 -580 0 0 {name=xinvref1}
C {inv.sym} 280 -580 0 0 {name=xinvref2}
C {pfd_cmos.sym} 670 -690 0 0 {name=xpfd}
C {lab_pin.sym} 240 -710 1 0 {name=p1 sig_type=std_logic lab=vddpll}
C {lab_pin.sym} 360 -710 1 0 {name=p2 sig_type=std_logic lab=vddpll}
C {lab_pin.sym} 360 -650 3 0 {name=p3 sig_type=std_logic lab=vss}
C {lab_pin.sym} 240 -650 3 0 {name=p4 sig_type=std_logic lab=vss}
C {lab_pin.sym} 520 -720 0 0 {name=p5 sig_type=std_logic lab=vddcp}
C {lab_pin.sym} 520 -700 0 0 {name=p6 sig_type=std_logic lab=vss}
C {lab_wire.sym} 480 -680 0 0 {name=p7 sig_type=std_logic lab=refbuf}
C {ipin.sym} 160 -680 0 0 {name=p8 lab=refclk}
C {charge_pump_adv.sym} 1110 -690 0 0 {name=xcp}
C {lab_wire.sym} 860 -720 0 0 {name=p9 sig_type=std_logic lab=dnb}
C {lab_wire.sym} 860 -700 0 0 {name=p10 sig_type=std_logic lab=upb}
C {lab_wire.sym} 860 -680 0 0 {name=p11 sig_type=std_logic lab=dn}
C {lab_wire.sym} 860 -660 0 0 {name=p12 sig_type=std_logic lab=up}
C {lab_pin.sym} 960 -980 0 0 {name=p13 sig_type=std_logic lab=vss}
C {lab_pin.sym} 960 -1060 0 0 {name=p14 sig_type=std_logic lab=vddpll}
C {opin.sym} 1340 -1080 0 0 {name=p15 lab=lock}
C {lab_pin.sym} 1030 -800 1 0 {name=p16 sig_type=std_logic lab=vddcp}
C {lab_pin.sym} 1110 -580 3 0 {name=p17 sig_type=std_logic lab=vss}
C {ring_osc.sym} 1870 -690 0 0 {name=xringosc}
C {lab_pin.sym} 1720 -710 0 0 {name=p18 sig_type=std_logic lab=vddvco}
C {lab_pin.sym} 1720 -670 0 0 {name=p19 sig_type=std_logic lab=vss}
C {divout.sym} 2710 -880 0 0 {name=xdivout}
C {lab_pin.sym} 2560 -910 2 1 {name=p24 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2560 -890 0 0 {name=p25 sig_type=std_logic lab=vss}
C {mmd.sym} 1730 -370 0 1 {name=xmmd}
C {loop_filter.sym} 1420 -670 0 0 {name=xloopfilter}
C {lab_pin.sym} 1460 -550 3 0 {name=p26 sig_type=std_logic lab=vss}
C {r2r_opamp.sym} 1770 -800 0 0 {name=xvctrlbuf}
C {lab_pin.sym} 1810 -800 3 0 {name=p27 sig_type=std_logic lab=vss}
C {lab_pin.sym} 1830 -900 3 1 {name=p28 sig_type=std_logic lab=vddvco}
C {opin.sym} 1990 -850 0 0 {name=p29 lab=vctrlbuf}
C {lab_wire.sym} 1610 -690 0 0 {name=p30 sig_type=std_logic lab=vctrl}
C {lab_wire.sym} 1240 -540 0 0 {name=p31 sig_type=std_logic lab=vctrlfb}
C {lab_pin.sym} 1650 -440 1 0 {name=p32 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 1650 -300 3 0 {name=p33 sig_type=std_logic lab=vss}
C {ipin.sym} 160 -900 0 0 {name=p35 lab=vss}
C {opin.sym} 2900 -910 0 0 {name=p36 lab=clkout}
C {inv.sym} 760 -310 0 1 {name=xinvfb1}
C {inv.sym} 640 -310 0 1 {name=xinvfb2}
C {lab_pin.sym} 680 -440 3 1 {name=p37 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 560 -440 3 1 {name=p38 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 560 -380 1 1 {name=p39 sig_type=std_logic lab=vss}
C {lab_pin.sym} 680 -380 1 1 {name=p40 sig_type=std_logic lab=vss}
C {lab_wire.sym} 480 -660 0 0 {name=p41 sig_type=std_logic lab=fbbuf}
C {lab_wire.sym} 1500 -410 0 0 {name=p42 sig_type=std_logic lab=fbclk}
C {lab_wire.sym} 1310 -690 0 0 {name=p45 sig_type=std_logic lab=cpout}
C {ipin.sym} 1180 -120 0 0 {name=p46 lab=NDIV[6..0]}
C {ipin.sym} 1180 -100 0 0 {name=p47 lab=FRACDIV[15..0]}
C {lab_wire.sym} 1790 -160 0 0 {name=p48 sig_type=std_logic lab=fbdiv[6..0]}
C {ipin.sym} 1180 -60 0 0 {name=p49 lab=OUTDIV[1:0]}
C {pll_ibias_generator.sym} 510 -900 0 0 {name=xbiasgen}
C {lab_pin.sym} 360 -940 0 0 {name=p50 sig_type=std_logic lab=vddpll}
C {lab_pin.sym} 360 -920 0 0 {name=p51 sig_type=std_logic lab=vss}
C {ipin.sym} 160 -820 0 0 {name=p52 lab=iztat_1u0}
C {vctrl_startup.sym} 1410 -850 0 1 {name=xvctrl_startup}
C {lab_pin.sym} 1560 -880 0 1 {name=p53 sig_type=std_logic lab=vddpll}
C {lab_pin.sym} 1560 -820 0 1 {name=p54 sig_type=std_logic lab=vss}
C {lab_pin.sym} 1560 -860 0 1 {name=p55 sig_type=std_logic lab=rstb}
C {lab_pin.sym} 1880 -390 0 1 {name=p56 sig_type=std_logic lab=rstb}
C {ipin.sym} 160 -860 0 0 {name=p57 lab=rstb}
C {lab_wire.sym} 2100 -690 0 0 {name=p58 sig_type=std_logic lab=vco180}
C {mash_1_1_dsm_vlog.sym} 1450 -130 0 0 {name=adsm model=dut
device_model=".model dut d_cosim simulation=\\"ivlng\\" sim_args=[\\"mash_1_1_dsm\\"]"}
C {lab_pin.sym} 1300 -140 0 0 {name=p43 sig_type=std_logic lab=rstb}
C {lab_pin.sym} 1050 -560 3 0 {name=p44 sig_type=std_logic lab=NDIV[6..3]}
C {lab_pin.sym} 960 -1000 2 1 {name=p59 sig_type=std_logic lab=rstb}
C {inv.sym} 1220 -310 0 1 {name=xinvfb3}
C {lab_pin.sym} 1140 -440 3 1 {name=p60 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 1140 -380 1 1 {name=p61 sig_type=std_logic lab=vss}
C {cml2cmos.sym} 2200 -830 0 0 {name=x1}
C {lab_pin.sym} 2240 -910 2 1 {name=p20 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2240 -830 0 0 {name=p21 sig_type=std_logic lab=vss}
C {cml2cmos.sym} 2200 -710 0 0 {name=x2}
C {lab_pin.sym} 2240 -790 2 1 {name=p22 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2240 -710 0 0 {name=p23 sig_type=std_logic lab=vss}
C {cml2cmos.sym} 2200 -590 0 0 {name=x3}
C {lab_pin.sym} 2240 -670 2 1 {name=p62 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2240 -590 0 0 {name=p63 sig_type=std_logic lab=vss}
C {cml2cmos.sym} 2200 -470 0 0 {name=x4}
C {lab_pin.sym} 2240 -550 2 1 {name=p64 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2240 -470 0 0 {name=p65 sig_type=std_logic lab=vss}
C {lab_wire.sym} 2100 -710 0 0 {name=p66 sig_type=std_logic lab=vco0}
C {lab_wire.sym} 2100 -670 0 0 {name=p67 sig_type=std_logic lab=vco90}
C {lab_wire.sym} 2100 -650 0 0 {name=p68 sig_type=std_logic lab=vco270}
C {lab_wire.sym} 2360 -870 0 0 {name=p69 sig_type=std_logic lab=buf0}
C {lab_wire.sym} 2360 -750 0 0 {name=p70 sig_type=std_logic lab=buf90}
C {lab_wire.sym} 2360 -630 0 0 {name=p71 sig_type=std_logic lab=buf180}
C {lab_wire.sym} 2360 -510 0 0 {name=p72 sig_type=std_logic lab=buf270}
C {divout.sym} 2710 -760 0 0 {name=xdivout1}
C {lab_pin.sym} 2560 -790 2 1 {name=p73 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2560 -770 0 0 {name=p74 sig_type=std_logic lab=vss}
C {opin.sym} 2900 -790 0 0 {name=p75 lab=clkout90}
C {lab_wire.sym} 1970 -410 0 0 {name=p76 sig_type=std_logic lab=buf180}
C {noconn.sym} 2380 -510 0 1 {name=l1}
C {ipin.sym} 160 -1060 0 0 {name=p77 lab=vddvco}
C {ipin.sym} 160 -1040 0 0 {name=p78 lab=vddcp}
C {ipin.sym} 160 -1020 0 0 {name=p79 lab=vddpll}
C {ipin.sym} 160 -1000 0 0 {name=p80 lab=vdddiv}
C {lock_detector.sym} 1110 -1030 0 0 {name=xlockdetect
}
