#!/usr/bin/env python3 -I
"""Replace the bus s16_an[1:0] / s16_an[0:1] by the 16 named core-side pins of the two custom pads, in the hand-maintained files:
verilog/rtl/slot16_wrapper.v, verilog/rtl/chipalooza_frame.v, verilog/rtl/digital_tb.v, xschem/chipalooza_frame.sym,
xschem/chipalooza_frame.sch, xschem/gf180mcu_ocd_chipalooza.sch. Run from the repository root, after make config padframe wrappers symbols
(the pin names and positions are read from the generated xschem/slot16_wrapper.sym and xschem/gf180mcu_padframe.sym)."""
import re, sys
def rd(p): return open(p).read()
def wr(p, s): open(p, "w").write(s)
# names in the order of the generated verilog/gl/slot16_wrapper_lvs.v
names = re.findall(r"^\s*inout (s16_an_[01]_\w+),", rd("verilog/gl/slot16_wrapper_lvs.v"), re.M)
assert len(names) == 16, names
def sympins(path):                      # name -> (x, y) of the pin box centre
    d = {}
    for m in re.finditer(r"^B 5 (\S+) (\S+) (\S+) (\S+) \{name=(\S+?) dir", rd(path), re.M):
        x1, y1, x2, y2 = map(float, m.groups()[:4]); d[m.group(5)] = ((x1 + x2) / 2, (y1 + y2) / 2)
    return d
wsym, psym = sympins("xschem/slot16_wrapper.sym"), sympins("xschem/gf180mcu_padframe.sym")
assert all(n in wsym and n in psym for n in names)
# ---- verilog
s = rd("verilog/rtl/slot16_wrapper.v")
old = "    inout wire [1:0] s16_an,\t// dedicated analog pad(s)\n"
assert old in s
wr("verilog/rtl/slot16_wrapper.v", s.replace(old, "".join(f"    inout wire {n},\n" for n in names).replace(names[0] + ",\n", names[0] + ",\t// core side of the two custom pads (pins as in custom_pads/gf180_cm_io), not a bus\n", 1)))
s = rd("verilog/rtl/chipalooza_frame.v")
assert "    inout  [1:0] s16_an,\n" in s and "\t.s16_an(s16_an),\n" in s
s = s.replace("    inout  [1:0] s16_an,\n", "".join(f"    inout  {n},\n" for n in names)).replace("\t.s16_an(s16_an),\n", "".join(f"\t.{n}({n}),\n" for n in names))
wr("verilog/rtl/chipalooza_frame.v", s)
s = rd("verilog/rtl/digital_tb.v"); assert "\t    .s16_an(),\n" in s
wr("verilog/rtl/digital_tb.v", s.replace("\t    .s16_an(),\n", "".join(f"\t    .{n}(),\n" for n in names)))
# ---- chipalooza_frame.sym: drop the bus pin, append 16 pins below the last one, enlarge the body
s = rd("xschem/chipalooza_frame.sym")
blk = ("B 5 147.5 327.5 152.5 332.5 {name=s16_an[0:1] dir=inout}\nL 7 130 330 150 330 {}\nT {s16_an[0:1]} 125 326 0 1 0.2 0.2 {}\n")
assert blk in s
add = ""
for k, n in enumerate(names):
    y = 550 + 20 * k
    add += f"B 5 147.5 {y-2.5} 152.5 {y+2.5} {{name={n} dir=inout}}\nL 7 130 {y} 150 {y} {{}}\nT {{{n}}} 125 {y-4} 0 1 0.2 0.2 {{}}\n"
s = s.replace(blk, "")
assert "-130 540 130 540" in s
s = s.replace("-130 540 130 540", "-130 870 130 870") + add
wr("xschem/chipalooza_frame.sym", s)
# ---- chipalooza_frame.sch: x19 = slot16_wrapper at (1130,4090) rot 2 flip 1: pin (px,py) -> (1130+px, 4090-py)
s = rd("xschem/chipalooza_frame.sch")
# Two existing wires of the frame schematic run through the left pin column of slot16_wrapper at y=4510 (#net64, 480..1300) and y=4690
# (#net63, 880..1360), where the generated symbol now has the pins s16_an_0_vbp and s16_an_1_en_hvd (all 18 wrappers share one row
# assignment, gen_xschem_sym.py). They are moved by 10 to y=4500 and y=4700, which are between pin rows; nothing else lies there for x < 1400.
for a, b in (("N 480 4510 480 4590 {lab=#net64}", "N 480 4500 480 4590 {lab=#net64}"),
             ("N 480 4510 1300 4510 {lab=#net64}", "N 480 4500 1300 4500 {lab=#net64}"),
             ("N 1300 4510 1300 4850 {lab=#net64}", "N 1300 4500 1300 4850 {lab=#net64}"),
             ("N 880 4690 1360 4690 {lab=#net63}", "N 880 4700 1360 4700 {lab=#net63}"),
             ("N 1360 4540 1360 4690 {lab=#net63}", "N 1360 4540 1360 4700 {lab=#net63}")):
    assert s.count(a + "\n") == 1, a
    s = s.replace(a + "\n", b + "\n")
w_old = "N 1030 4450 1110 4450 {lab=s16_an[0:1]}\n"; i_old = "C {iopin.sym} 1030 4450 0 1 {name=p827 lab=s16_an[0:1]}\n"
assert w_old in s and i_old in s and "C {slot16_wrapper.sym} 1130 4090 2 1 {name=x19}" in s
# No stub wires: the pin positions of the symbol are free of other wires, but the
# wires that other slots route at x=1010..1040 and y=4670..4960 would cross a stub. The pin gets a lab_pin; the frame port is an iopin
# of the same name in the free area left of the drawing (x=250; the drawing starts at x=350).
nw = ni = ""
for k, n in enumerate(names):
    px, py = wsym[n]; x, y = int(1130 + px), int(4090 - py)
    assert x == 1110, (n, x)
    nw += f"C {{lab_pin.sym}} 1110 {y} 0 1 {{name=p{9000+k} sig_type=std_logic lab={n}}}\n"
    ni += f"C {{iopin.sym}} 250 {y} 0 1 {{name=p{9300+k} lab={n}}}\n"
s = s.replace(w_old, "").replace(i_old, nw + ni)
wr("xschem/chipalooza_frame.sch", s)
# ---- gf180mcu_ocd_chipalooza.sch: x2 = chipalooza_frame at (-640,-650) rot 0: pin (150, y) -> (-490, -650+y); x1 = padframe at (0,0)
s = rd("xschem/gf180mcu_ocd_chipalooza.sch")
w_old = "N -490 -320 -450 -320 {lab=s16_an[0:1]}\n"; l_old = "C {lab_pin.sym} -450 -320 0 1 {name=p86 sig_type=std_logic lab=s16_an[0:1]}\n"
assert w_old in s and l_old in s and "C {gf180mcu_padframe.sym} 0 0 0 0 {name=x1}" in s and "C {chipalooza_frame.sym} -640 -650 0 0 {name=x2}" in s
nw = nl = ""
for k, n in enumerate(names):
    yf = int(-650 + 550 + 20 * k); px, py = psym[n]; xp, yp = int(px), int(py)
    # the padframe symbol has its pins on both sides: dir=in on the left (x<0), dir=out on the right (x>0)
    xo = xp + 40 if xp > 0 else xp - 40
    nw += f"N -490 {yf} -450 {yf} {{lab={n}}}\n" + f"N {min(xp,xo)} {yp} {max(xp,xo)} {yp} {{lab={n}}}\n"
    nl += f"C {{lab_pin.sym}} -450 {yf} 0 1 {{name=p{9100+k} sig_type=std_logic lab={n}}}\n" + f"C {{lab_pin.sym}} {xo} {yp} 0 {0 if xp > 0 else 1} {{name=p{9200+k} sig_type=std_logic lab={n}}}\n"
wr("xschem/gf180mcu_ocd_chipalooza.sch", s.replace(w_old, nw).replace(l_old, nl))
print("done:", len(names), "pins")
