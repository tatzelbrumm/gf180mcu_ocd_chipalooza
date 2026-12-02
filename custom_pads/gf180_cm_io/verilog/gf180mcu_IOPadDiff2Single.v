// gf180mcu_IOPadDiff2Single: port directions as seen from the pad (read by the harness's scripts/parse_config.py)
module gf180mcu_IOPadDiff2Single (DVDD, DVSS, VDD, VSS, pad, vinp, vinn, vref, iref, en_3v3, en_3v3_b);
    inout DVDD;
    inout DVSS;
    inout VDD;
    inout VSS;
    inout pad;
    input vinp;
    input vinn;
    input vref;
    inout iref;
    input en_3v3;
    input en_3v3_b;
endmodule
