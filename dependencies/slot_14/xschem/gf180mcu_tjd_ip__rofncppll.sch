v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
T {NOTE: 0/90 quadrature phase not maintained after division.
The divider is placed after buf90 as a lazy way to match the 
0/90 clock delays in the /1 case only.} 2520 -1050 0 0 0.2 0.2 {}
T {1 pF} 1900 -900 0 0 0.2 0.2 {}
N 130 -740 170 -740 {
lab=refclk}
N 250 -740 290 -740 {
lab=#net1}
N 370 -740 490 -740 {
lab=refbuf}
N 790 -780 930 -780 {
lab=dnb}
N 790 -760 930 -760 {
lab=upb}
N 790 -740 930 -740 {
lab=dn}
N 790 -720 930 -720 {
lab=up}
N 850 -1100 930 -1100 {
lab=up}
N 870 -1080 930 -1080 {
lab=dn}
N 810 -1140 930 -1140 {
lab=#net2}
N 1230 -1140 1310 -1140 {
lab=lock}
N 1990 -770 2090 -770 {
lab=vco0}
N 1990 -750 2050 -750 {
lab=vco180}
N 2450 -930 2530 -930 {
lab=buf0}
N 1850 -470 2050 -470 {
lab=buf270}
N 1260 -700 1290 -700 {
lab=vctrlfb}
N 1230 -750 1290 -750 {
lab=cpout}
N 1120 -640 1120 -600 {
lab=vctrlfb}
N 1120 -600 1260 -600 {
lab=vctrlfb}
N 1260 -700 1260 -600 {
lab=vctrlfb}
N 1530 -750 1690 -750 {
lab=vctrl}
N 1860 -910 1900 -910 {
lab=vctrlbuf}
N 1720 -900 1740 -900 {
lab=vctrlbuf}
N 1720 -900 1720 -820 {
lab=vctrlbuf}
N 1720 -820 1880 -820 {
lab=vctrlbuf}
N 1880 -910 1880 -820 {
lab=vctrlbuf}
N 1680 -920 1740 -920 {
lab=vctrl}
N 1640 -920 1680 -920 {
lab=vctrl}
N 1900 -910 1960 -910 {
lab=vctrlbuf}
N 2830 -970 2870 -970 {
lab=clkout}
N 570 -470 610 -470 {
lab=#net3}
N 390 -720 490 -720 {
lab=fbbuf}
N 390 -720 390 -470 {
lab=fbbuf}
N 390 -470 490 -470 {
lab=fbbuf}
N 1150 -160 1270 -160 {
lab=NDIV[6:0]}
N 1150 -140 1270 -140 {
lab=FRACDIV[15:0]}
N 1890 -430 1890 -240 {
lab=fbdiv[6..0]}
N 1850 -430 1890 -430 {
lab=fbdiv[6..0]}
N 2490 -910 2530 -910 {
lab=OUTDIV[1:0]}
N 1150 -120 2310 -120 {
lab=OUTDIV[1:0]}
N 250 -940 330 -940 {
lab=iztat_1u0}
N 250 -940 250 -880 {
lab=iztat_1u0}
N 130 -880 250 -880 {
lab=iztat_1u0}
N 850 -1100 850 -720 {
lab=up}
N 690 -920 1060 -920 {
lab=#net4}
N 1060 -920 1060 -860 {
lab=#net4}
N 690 -940 1080 -940 {
lab=#net5}
N 1080 -940 1080 -860 {
lab=#net5}
N 690 -960 1100 -960 {
lab=#net6}
N 1100 -960 1100 -860 {
lab=#net6}
N 1640 -920 1640 -750 {
lab=vctrl}
N 870 -1080 870 -740 {
lab=dn}
N 1530 -900 1590 -900 {
lab=cpout}
N 1570 -220 1890 -220 {
lab=fbdiv[6..0]}
N 1890 -240 1890 -220 {
lab=fbdiv[6..0]}
N 1190 -470 1190 -220 {
lab=fbclk}
N 1020 -640 1020 -620 {
lab=NDIV[6:3]}
N 1030 -470 1070 -470 {
lab=#net7}
N 690 -470 1030 -470 {
lab=#net7}
N 1150 -470 1190 -470 {
lab=fbclk}
N 1190 -470 1550 -470 {
lab=fbclk}
N 2090 -940 2090 -770 {
lab=vco0}
N 2090 -940 2170 -940 {
lab=vco0}
N 2090 -770 2090 -680 {
lab=vco0}
N 2090 -680 2170 -680 {
lab=vco0}
N 2050 -750 2100 -750 {
lab=vco180}
N 2100 -920 2100 -750 {
lab=vco180}
N 2100 -920 2170 -920 {
lab=vco180}
N 2100 -750 2100 -700 {
lab=vco180}
N 2100 -700 2170 -700 {
lab=vco180}
N 1990 -730 2110 -730 {
lab=vco90}
N 2110 -820 2110 -730 {
lab=vco90}
N 2110 -820 2170 -820 {
lab=vco90}
N 2110 -730 2110 -560 {
lab=vco90}
N 2110 -560 2170 -560 {
lab=vco90}
N 1990 -710 2120 -710 {
lab=vco270}
N 2120 -800 2120 -710 {
lab=vco270}
N 2120 -800 2170 -800 {
lab=vco270}
N 2120 -710 2120 -580 {
lab=vco270}
N 2120 -580 2170 -580 {
lab=vco270}
N 2270 -930 2350 -930 {
lab=buf0}
N 2270 -810 2350 -810 {
lab=buf90}
N 2270 -690 2350 -690 {
lab=buf180}
N 2270 -570 2350 -570 {
lab=buf270}
N 2450 -810 2530 -810 {
lab=buf90}
N 2830 -850 2870 -850 {
lab=clkout90}
N 2490 -790 2530 -790 {
lab=OUTDIV[1:0]}
N 2350 -930 2450 -930 {
lab=buf0}
N 2350 -810 2450 -810 {
lab=buf90}
N 2470 -910 2490 -910 {
lab=OUTDIV[1:0]}
N 2470 -910 2470 -470 {
lab=OUTDIV[1:0]}
N 2470 -790 2490 -790 {
lab=OUTDIV[1:0]}
N 690 -1020 810 -1020 {
lab=#net2}
N 810 -1140 810 -1020 {
lab=#net2}
N 690 -1000 1780 -1000 {
lab=#net8}
N 1780 -1000 1780 -960 {
lab=#net8}
N 690 -980 1610 -980 {
lab=#net9}
N 1610 -710 1690 -710 {
lab=#net9}
N 2050 -470 2390 -470 {
lab=buf270}
N 2470 -470 2470 -120 {
lab=OUTDIV[1:0]}
N 2310 -120 2470 -120 {
lab=OUTDIV[1:0]}
N 1610 -980 1610 -710 {
lab=#net9}
N 1590 -900 1590 -840 {
lab=cpout}
N 1270 -840 1590 -840 {
lab=cpout}
N 1270 -840 1270 -750 {
lab=cpout}
N 1190 -220 1190 -180 {
lab=fbclk}
N 1190 -180 1270 -180 {
lab=fbclk}
N 1940 -910 1940 -900 {
lab=vctrlbuf}
N 2350 -570 2390 -570 {
lab=buf270}
N 2390 -570 2390 -470 {
lab=buf270}
C {inv.sym} 130 -640 0 0 {name=xinvref3}
C {inv.sym} 250 -640 0 0 {name=xinvref4}
C {pfd_cmos.sym} 640 -750 0 0 {name=xpfd1}
C {lab_pin.sym} 210 -770 1 0 {name=p61 sig_type=std_logic lab=vddcp}
C {lab_pin.sym} 330 -770 1 0 {name=p62 sig_type=std_logic lab=vddcp}
C {lab_pin.sym} 330 -710 3 0 {name=p63 sig_type=std_logic lab=vss}
C {lab_pin.sym} 210 -710 3 0 {name=p64 sig_type=std_logic lab=vss}
C {lab_pin.sym} 490 -780 0 0 {name=p65 sig_type=std_logic lab=vddcp}
C {lab_pin.sym} 490 -760 0 0 {name=p66 sig_type=std_logic lab=vss}
C {lab_wire.sym} 450 -740 0 0 {name=p67 sig_type=std_logic lab=refbuf}
C {ipin.sym} 130 -740 0 0 {name=p68 lab=refclk}
C {charge_pump_adv.sym} 1080 -750 0 0 {name=xcp1}
C {lab_wire.sym} 830 -780 0 0 {name=p69 sig_type=std_logic lab=dnb}
C {lab_wire.sym} 830 -760 0 0 {name=p70 sig_type=std_logic lab=upb}
C {lab_wire.sym} 830 -740 0 0 {name=p71 sig_type=std_logic lab=dn}
C {lab_wire.sym} 830 -720 0 0 {name=p72 sig_type=std_logic lab=up}
C {lab_pin.sym} 930 -1040 0 0 {name=p73 sig_type=std_logic lab=vss}
C {lab_pin.sym} 930 -1120 0 0 {name=p74 sig_type=std_logic lab=vddpll}
C {opin.sym} 1310 -1140 0 0 {name=p75 lab=lock}
C {lab_pin.sym} 1000 -860 1 0 {name=p76 sig_type=std_logic lab=vddcp}
C {lab_pin.sym} 1080 -640 3 0 {name=p77 sig_type=std_logic lab=vss}
C {ring_osc.sym} 1840 -750 0 0 {name=xringosc1}
C {lab_pin.sym} 1690 -770 0 0 {name=p78 sig_type=std_logic lab=vddvco}
C {lab_pin.sym} 1690 -730 0 0 {name=p79 sig_type=std_logic lab=vss}
C {divout.sym} 2680 -940 0 0 {name=xdivout1}
C {lab_pin.sym} 2530 -970 2 1 {name=p80 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2530 -950 0 0 {name=p81 sig_type=std_logic lab=vss}
C {mmd.sym} 1700 -430 0 1 {name=xmmd1}
C {loop_filter.sym} 1390 -730 0 0 {name=xloopfilter1}
C {lab_pin.sym} 1430 -610 3 0 {name=p82 sig_type=std_logic lab=vss}
C {r2r_opamp.sym} 1740 -860 0 0 {name=xvctrlbuf1}
C {lab_pin.sym} 1780 -860 3 0 {name=p83 sig_type=std_logic lab=vss}
C {lab_pin.sym} 1800 -960 3 1 {name=p84 sig_type=std_logic lab=vddvco}
C {opin.sym} 1960 -910 0 0 {name=p85 lab=vctrlbuf}
C {lab_wire.sym} 1580 -750 0 0 {name=p86 sig_type=std_logic lab=vctrl}
C {lab_wire.sym} 1210 -600 0 0 {name=p87 sig_type=std_logic lab=vctrlfb}
C {lab_pin.sym} 1620 -500 1 0 {name=p88 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 1620 -360 3 0 {name=p89 sig_type=std_logic lab=vss}
C {ipin.sym} 130 -960 0 0 {name=p90 lab=vss}
C {opin.sym} 2870 -970 0 0 {name=p91 lab=clkout}
C {inv.sym} 730 -370 0 1 {name=xinvfb3}
C {inv.sym} 610 -370 0 1 {name=xinvfb4}
C {lab_pin.sym} 650 -500 3 1 {name=p92 sig_type=std_logic lab=vddcp}
C {lab_pin.sym} 530 -500 3 1 {name=p93 sig_type=std_logic lab=vddcp}
C {lab_pin.sym} 530 -440 1 1 {name=p94 sig_type=std_logic lab=vss}
C {lab_pin.sym} 650 -440 1 1 {name=p95 sig_type=std_logic lab=vss}
C {lab_wire.sym} 450 -720 0 0 {name=p96 sig_type=std_logic lab=fbbuf}
C {lab_wire.sym} 1470 -470 0 0 {name=p97 sig_type=std_logic lab=fbclk}
C {lab_wire.sym} 1280 -750 0 0 {name=p98 sig_type=std_logic lab=cpout}
C {ipin.sym} 1150 -160 0 0 {name=p99 lab=NDIV[6:0]}
C {ipin.sym} 1150 -140 0 0 {name=p100 lab=FRACDIV[15:0]}
C {lab_wire.sym} 1760 -220 0 0 {name=p101 sig_type=std_logic lab=fbdiv[6..0]}
C {ipin.sym} 1150 -120 0 0 {name=p102 lab=OUTDIV[1:0]}
C {pll_ibias_generator.sym} 480 -960 0 0 {name=xbiasgen1}
C {lab_pin.sym} 330 -1000 0 0 {name=p103 sig_type=std_logic lab=vddpll}
C {lab_pin.sym} 330 -980 0 0 {name=p104 sig_type=std_logic lab=vss}
C {ipin.sym} 130 -880 0 0 {name=p105 lab=iztat_1u0}
C {vctrl_startup.sym} 1380 -910 0 1 {name=xvctrl_startup1}
C {lab_pin.sym} 1530 -940 0 1 {name=p106 sig_type=std_logic lab=vddpll}
C {lab_pin.sym} 1530 -880 0 1 {name=p107 sig_type=std_logic lab=vss}
C {lab_pin.sym} 1530 -920 0 1 {name=p108 sig_type=std_logic lab=rstb}
C {lab_pin.sym} 1850 -450 0 1 {name=p109 sig_type=std_logic lab=rstb}
C {ipin.sym} 130 -920 0 0 {name=p110 lab=rstb}
C {lab_wire.sym} 2070 -750 0 0 {name=p111 sig_type=std_logic lab=vco180}
C {lab_pin.sym} 1020 -620 3 0 {name=p113 sig_type=std_logic lab=NDIV[6:3]}
C {lab_pin.sym} 930 -1060 2 1 {name=p114 sig_type=std_logic lab=rstb}
C {inv.sym} 1190 -370 0 1 {name=xinvfb5}
C {lab_pin.sym} 1110 -500 3 1 {name=p115 sig_type=std_logic lab=vddcp}
C {lab_pin.sym} 1110 -440 1 1 {name=p116 sig_type=std_logic lab=vss}
C {cml2cmos.sym} 2170 -890 0 0 {name=x1}
C {lab_pin.sym} 2210 -970 2 1 {name=p117 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2210 -890 0 0 {name=p118 sig_type=std_logic lab=vss}
C {cml2cmos.sym} 2170 -770 0 0 {name=x2}
C {lab_pin.sym} 2210 -850 2 1 {name=p119 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2210 -770 0 0 {name=p120 sig_type=std_logic lab=vss}
C {cml2cmos.sym} 2170 -650 0 0 {name=x3}
C {lab_pin.sym} 2210 -730 2 1 {name=p121 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2210 -650 0 0 {name=p122 sig_type=std_logic lab=vss}
C {cml2cmos.sym} 2170 -530 0 0 {name=x4}
C {lab_pin.sym} 2210 -610 2 1 {name=p123 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2210 -530 0 0 {name=p124 sig_type=std_logic lab=vss}
C {lab_wire.sym} 2070 -770 0 0 {name=p125 sig_type=std_logic lab=vco0}
C {lab_wire.sym} 2070 -730 0 0 {name=p126 sig_type=std_logic lab=vco90}
C {lab_wire.sym} 2070 -710 0 0 {name=p127 sig_type=std_logic lab=vco270}
C {lab_wire.sym} 2330 -930 0 0 {name=p128 sig_type=std_logic lab=buf0}
C {lab_wire.sym} 2330 -810 0 0 {name=p129 sig_type=std_logic lab=buf90}
C {lab_wire.sym} 2330 -690 0 0 {name=p130 sig_type=std_logic lab=buf180}
C {lab_wire.sym} 2330 -570 0 0 {name=p131 sig_type=std_logic lab=buf270}
C {divout.sym} 2680 -820 0 0 {name=xdivout2}
C {lab_pin.sym} 2530 -850 2 1 {name=p132 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 2530 -830 0 0 {name=p133 sig_type=std_logic lab=vss}
C {opin.sym} 2870 -850 0 0 {name=p134 lab=clkout90}
C {lab_wire.sym} 1940 -470 0 0 {name=p135 sig_type=std_logic lab=buf180}
C {noconn.sym} 2350 -690 0 1 {name=l1}
C {ipin.sym} 130 -1120 0 0 {name=p136 lab=vddvco}
C {ipin.sym} 130 -1100 0 0 {name=p137 lab=vddcp}
C {ipin.sym} 130 -1080 0 0 {name=p138 lab=vddpll}
C {ipin.sym} 130 -1060 0 0 {name=p139 lab=vdddiv}
C {lock_detector.sym} 1080 -1090 0 0 {name=xlockdetect1
}
C {dsm.sym} 1420 -180 0 0 {name=xdsm}
C {lab_pin.sym} 1270 -220 0 0 {name=p1 sig_type=std_logic lab=vdddiv}
C {lab_pin.sym} 1270 -200 0 0 {name=p2 sig_type=std_logic lab=vss}
C {symbols/cap_mim_2f0fF.sym} 1940 -870 0 0 {name=C2
W=15.6u
L=15.6u
model=cap_mim_2f0fF
spiceprefix=X
m=2}
C {lab_pin.sym} 1940 -840 3 0 {name=p3 sig_type=std_logic lab=vss}
