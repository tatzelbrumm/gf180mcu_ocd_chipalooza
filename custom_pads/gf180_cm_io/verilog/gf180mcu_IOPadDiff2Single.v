// gf180mcu_IOPadDiff2Single: port directions as seen from the pad (read by the harness's scripts/parse_config.py)
module gf180mcu_IOPadDiff2Single (DVDD, DVSS, VDD, VSS, pad, en_hvd, vfb, vabp, a, vcn2, b, vabn);
    inout DVDD;
    inout DVSS;
    inout VDD;
    inout VSS;
    inout pad;
    input en_hvd;
    output vfb;
    input vabp;
    input a;
    input vcn2;
    input b;
    input vabn;
endmodule
