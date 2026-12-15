v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 300 -460 300 -390 {
lab=cin}
N 120 -460 300 -460 {
lab=cin}
N 300 350 300 410 {
lab=#net1}
N 1020 -460 1020 -390 {
lab=#net1}
N 1020 350 1020 410 {
lab=#net2}
N 300 410 660 410 {
lab=#net1}
N 660 -460 660 410 {
lab=#net1}
N 660 -460 1020 -460 {
lab=#net1}
N 1740 -460 1740 -390 {
lab=#net2}
N 1740 350 1740 410 {
lab=#net3}
N 1020 410 1380 410 {
lab=#net2}
N 1380 -460 1380 410 {
lab=#net2}
N 1380 -460 1740 -460 {
lab=#net2}
N 1740 410 2100 410 {
lab=#net3}
N 2100 -460 2100 410 {
lab=#net3}
N 2100 -460 2460 -460 {
lab=#net3}
N 2520 -460 2520 -90 {
lab=#net3}
N 2460 -460 2520 -460 {
lab=#net3}
N 2520 50 2520 410 {
lab=cout}
N 1740 -390 1740 -80 {
lab=#net2}
N 1740 60 1740 350 {
lab=#net3}
N 1020 -390 1020 -60 {
lab=#net1}
N 1020 80 1020 350 {
lab=#net2}
N 300 -390 300 -60 {
lab=cin}
N 300 80 300 350 {
lab=#net1}
C {ipin.sym} 120 -460 0 0 {name=p81 lab=cin}
C {opin.sym} 2520 410 1 0 {name=p82 lab=cout}
C {ipin.sym} -100 -340 0 0 {name=p131 lab=a[15:0]}
C {ipin.sym} -100 -300 0 0 {name=p132 lab=b[15:0]
}
C {ipin.sym} -100 -420 0 0 {name=p133 lab=vdd}
C {ipin.sym} -100 -400 0 0 {name=p134 lab=vss}
C {opin.sym} 2840 280 0 0 {name=p135 lab=s[15:0]}
C {adder4.sym} 2480 -20 0 0 {name=x41}
C {lab_pin.sym} 2460 -90 2 1 {name=p136 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 2460 50 2 1 {name=p137 sig_type=std_logic lab=vss}
C {lab_pin.sym} 2580 -20 2 0 {name=p138 sig_type=std_logic lab=s[15:12]}
C {lab_pin.sym} 2380 -50 2 1 {name=p139 sig_type=std_logic lab=a[15:12]}
C {lab_pin.sym} 2380 10 2 1 {name=p140 sig_type=std_logic lab=b[15:12]}
C {adder4.sym} 1700 -10 0 0 {name=x31}
C {lab_pin.sym} 1680 -80 2 1 {name=p61 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 1680 60 2 1 {name=p62 sig_type=std_logic lab=vss}
C {lab_pin.sym} 1800 -10 2 0 {name=p63 sig_type=std_logic lab=s[11:8]}
C {lab_pin.sym} 1600 -40 2 1 {name=p64 sig_type=std_logic lab=a[11:8]}
C {lab_pin.sym} 1600 20 2 1 {name=p65 sig_type=std_logic lab=b[11:8]}
C {adder4.sym} 980 10 0 0 {name=x21}
C {lab_pin.sym} 960 -60 2 1 {name=p41 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 960 80 2 1 {name=p42 sig_type=std_logic lab=vss}
C {lab_pin.sym} 1080 10 2 0 {name=p43 sig_type=std_logic lab=s[7:4]}
C {lab_pin.sym} 880 -20 2 1 {name=p44 sig_type=std_logic lab=a[7:4]}
C {lab_pin.sym} 880 40 2 1 {name=p45 sig_type=std_logic lab=b[7:4]}
C {adder4.sym} 260 10 0 0 {name=x11}
C {lab_pin.sym} 240 -60 2 1 {name=p21 sig_type=std_logic lab=vdd}
C {lab_pin.sym} 240 80 2 1 {name=p22 sig_type=std_logic lab=vss}
C {lab_pin.sym} 360 10 2 0 {name=p23 sig_type=std_logic lab=s[3:0]}
C {lab_pin.sym} 160 -20 2 1 {name=p24 sig_type=std_logic lab=a[3:0]}
C {lab_pin.sym} 160 40 2 1 {name=p25 sig_type=std_logic lab=b[3:0]}
