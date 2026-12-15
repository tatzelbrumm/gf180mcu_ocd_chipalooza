// gf180mcu_IOPadSingle2Diff: port directions as seen from the pad (read by the harness's scripts/parse_config.py)
module gf180mcu_IOPadSingle2Diff (DVDD, DVSS, VDD, VSS, pad, outn, outp, vref, vbp, vcm, x, y, xc, yc);
    inout DVDD;
    inout DVSS;
    inout VDD;
    inout VSS;
    inout pad;
    input outn;
    input outp;
    input vref;
    input vbp;
    input vcm;
    output x;
    output y;
    output xc;
    output yc;
endmodule
