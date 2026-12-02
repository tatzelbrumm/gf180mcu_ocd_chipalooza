// gf180mcu_IOPadSingle2Diff: port directions as seen from the pad (read by the harness's scripts/parse_config.py)
module gf180mcu_IOPadSingle2Diff (DVDD, DVSS, VDD, VSS, pad, outp, outn, vcm, vref, iref, en_3v3, en_3v3_b);
    inout DVDD;
    inout DVSS;
    inout VDD;
    inout VSS;
    inout pad;
    output outp;
    output outn;
    input vcm;
    input vref;
    inout iref;
    input en_3v3;
    input en_3v3_b;
endmodule
