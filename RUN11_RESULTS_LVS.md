# Run 11 LVS (extract-top rc 0, 1717 s, with the locking workaround; every LVS result depends on RUN11_CHANGES items 5 to 7/8)

## Observations from our run 11 (Tim's fd1c3ba; full-chip and pad-ring LVS scripts unchanged since his IHP translation b8d5ede)

For the owner to pass to Tim; we do not contact Tim. Status: [V] verified in this run with the file / line named; [I] inferred.

| # | Observation | File, line | Effect | Status |
| --- | --- | --- | --- | --- |
| 1 | reference netlist `netlist/schematic/gf180mcu_ocd_io.spice` ("custom version" of the foundry I/O netlist) is read but not in the repository (no commit has it; the line dates from `b8d5ede`) | `validate/run_lvs_ocd_chipalooza.sh:23`, `validate/run_lvs_padframe.sh:23`, `validate/run_lvs_chipalooza_frame.sh` | netgen stops at the read | [V] |
| 2 | SRAM read from `libs.ref/gf180mcu_ocd_ip_sram/cdl/...cdl`, which the PDK (open_pdks `e7a6777`) does not have; Tim's own frame script reads `spice/` | `validate/run_lvs_ocd_chipalooza.sh` (line after "SRAM read from CDL"); cf. `validate/run_lvs_chipalooza_frame.sh:31` | netgen stops at the read | [V] |
| 3 | padframe verilog (from `scripts/gf180mcu_padframe_template.v`) uses the IHP pad pin names `iovdd iovss vdd vss`; the GF cells have `DVDD DVSS VDD VSS` (PDK `gf180mcu_ocd_io.spice:592`) | `verilog/gl/gf180mcu_padframe.v` (89 x `iovdd`) | 448 "pin ... not in the cell definition" errors (4 cor, 38 asig_5p0, 12 bi_24t, 7 vdd, 7 vss, 3 dvdd, 6 dvss, 3 in_c instances) | [V] |
| 4 | `flatten class ... gf180mcu_SecondaryProtection`: an IHP cell that the GF layout does not have | `validate/run_lvs_ocd_chipalooza.sh` (netgen.tcl line 52), `validate/run_lvs_padframe.sh:37-38` | netgen aborts ("No such cell"), no comparison | [V] |
| 5 | the scripts end with `exit 0` | both LVS scripts | `make lvs-top` returns rc 0 although netgen failed (3 times in this run) | [V] |
| 6 | custom pads in the generated padframe verilog: `scripts/parse_config.py` (`make config`, which writes `verilog/gl/gf180mcu_padframe.v` from `scripts/gf180mcu_padframe_template.v`) handles the placeholder `PAD_<n>_<k>_SIGNALS` only for `gf180mcu_ocd_io__in*`, `__asig_5p0` and `__bi_*` (lines 202..243); any other pad type prints `Bad pad type` and leaves the line as it is (241..242). In `PAD_<n>_<k>_PAD` (192..201) a non-analog pad gets `.PAD(' + signal_name + ')` (201), but `signal_name` is set only in the SIGNALS branch (203), so it still holds the previous pad's name. The tcl branch for `gen_padframe.tcl` (364..) has the same three types | generated `verilog/gl/gf180mcu_padframe.v:1024-1043`: `pad_s16_an_0` `.PAD(s15_an_1)`, `PAD_16_0_SIGNALS`; `pad_s16_an_1` `.PAD(s16_an_0)`, `PAD_16_1_SIGNALS`; from `config.txt:168-170` (`s15_an[1]: gf180mcu_ocd_io__asig_5p0 s15_an_1`, `s16_an[0]: gf180mcu_IOPadSingle2Diff s16_an_0`, `s16_an[1]: gf180mcu_IOPadDiff2Single s16_an_1`); `logs/config.log` lines 3..9 `Bad pad type` | netgen ignores the placeholders; no usable reference instance of either custom pad. The shift is in the generator, not in our config edit (our lines give signal names `s16_an_0` / `s16_an_1`). `make config` ran in run 11 (rc 0) | [V] code and run; the tcl branch as cause of the missing core-pin labels (run 8) [I] |
| 7 | `gf180mcu_ocd_Split200 splitter[1:0]` (IHP) in the padframe verilog; no such cell in GF | `verilog/gl/gf180mcu_padframe.v:180` | 2 reference-only placeholder instances | [V] |
| 8 | `drc-final` asks KLayout for top cell `${PROJECT}` = `gf180mcu_ocd_chipalooza_final`, but the fill step (`scripts/run_gen_filled_final_gds.sh`, `fill_all.rb`) keeps the top cell `gf180mcu_ocd_chipalooza` | `validate/run_klayout_drc_final.sh` (the klayout line: `-rd topcell=${PROJECT}`; `PROJECT` defaults to `gf180mcu_ocd_chipalooza_final`) | KLayout stops after 5 s ("Cell name gf180mcu_ocd_chipalooza_final not found in input layout"), the script still exits 0 | [V] |

## Option A ("fork LVS fixes, scratch only"): `comp_gf180mcu_ocd_chipalooza.A.out`, `lvs-top.A.log`

Final result: **Netlists do not match.** Top level `gf180mcu_ocd_chipalooza`: layout 720 devices / 1892 nets, reference
663 / 1987. Black boxes: `constant_block`, `gf180mcu_ocd_io__fill5` (reference), the SRAM (layout).

| Cell | Result | Cause group |
| --- | --- | --- |
| `housekeeping_top` | match, 5020 = 5020 devices, 4872 = 4872 nets | Tim's |
| `gf180mcu_ocd_ip__biasgen` | do not match: 97 = 97 devices, 79 vs 80 nets | Tim's IP |
| `slot16_wrapper` and the other slot wrappers | device classes equivalent; slot contents abstract (LEFview) by design, so `slot_16` itself is not compared | frame (by design) |
| `chipalooza_frame` | 391 / 1691 vs 410 / 1728: `fillcap_4` merges (43 -> 1 vs 43 -> 19), one `r` only in the reference | Tim's frame |
| `gf180mcu_padframe` | 244 / 284 vs 187 / 250: the layout has our two pads (extracted as subcells, flattened as unmatched: `nfet/pfet_06v0_dss`, `ppolyf_u_1k_6p0`, `diode_pd2nw_06v0`, `cap_nmos_06v0_b`, extra `nfet/pfet_06v0`, `ppolyf_u`), the reference has none of them (defect 6); `gf180mcu_ocd_Split200` x 2 reference only (defect 7) | **our pads (not comparable: no reference instance)**; PDK frame (Split200) |
| `gf180mcu_ocd_chipalooza` | the padframe and frame differences above | — |

Our pads: **not comparable** in this flow. Also noted: the extracted pad subcircuits have ports `DVSS VDD VSS pad ...`
without `DVDD` (`netlist/layout/gf180mcu_ocd_chipalooza.spice:1611, 1730`) [O, not investigated].

## Option A+ ("fork LVS fixes + pad spice, scratch only"): `comp_gf180mcu_ocd_chipalooza.Aplus.out`, `lvs-top.Aplus.log`

Same result and the same counts at every level as A (top 720 / 1892 vs 663 / 1987, padframe 244 / 284 vs 187 / 250):
reading the pads' spice adds definitions that no reference instance uses (defect 6). **Not comparable either.**
