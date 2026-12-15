/* Top level assembly into the wrapper */
/* For LVS only ! */

`default_nettype none

module slot_15 (
	/* Direct analog connections */
	inout  wire [ 0:1] s15_an,

	/* Power */
	inout  wire        vdd_3v3,
	inout  wire        vss_5v0,
	inout  wire        vdd_5v0,
	inout  wire        vss_3v3,

	/* Muxed analog connections */
	inout  wire        analog_bus3,
	inout  wire        analog_bus2,
	inout  wire        analog_bus1,
	inout  wire        analog_bus0,

	/* Voltage / Current references */
	inout  wire        vbias,
	inout  wire        ibias0,
	inout  wire        ibias1,

	/* Digital */
	output wire [11:0] dig_out,
	input  wire [23:0] dig_in,
	input  wire        reset,
	input  wire        enable,
	input  wire        clk
);

	/* Signals */
	wire GND;

	wire [0:1] cal;

	wire       clk_ref;
	wire [3:0] clk_out;
	wire       clk_mux;
	wire       clk_div_0;
	wire       clk_div_m;

	wire       vco_ctrl;

	/* Full Speed transmit test */
	fstx_test fstx_I[0:1] (
		.DVSS    (GND),
		.DVDD    (vdd_3v3),
		.d       ({dig_in[11], dig_in[8]}),
		.oe      ({dig_in[10], dig_in[9]}),
		.cal_d   (dig_in[13]),
		.cal_oe  (dig_in[12]),
		.trim0   (dig_in[17]),
		.trim1   (dig_in[16]),
		.trim2   (dig_in[15]),
		.trim3   (dig_in[14]),
		.out     (s15_an),
		.cal_out (cal)
	);

	/* Analog muxing */
	asw_5v0 asw_0_I[5:0] (
		.VGND  (GND),
		.VDPWR (vdd_3v3),
		.VAPWR (vdd_5v0),
		.ctrl  (dig_in[23:18]),
		.a0    ({vdd_3v3, GND, s15_an[1], s15_an[0], cal[1], cal[0]}),
		.a1    (analog_bus0)
	);

	asw_5v0 asw_1_I[0:1] (
		.VGND  (GND),
		.VDPWR (vdd_3v3),
		.VAPWR (vdd_5v0),
		.ctrl  (dig_in[19:18]),
		.a0    ({cal[1], cal[0]}),
		.a1    (analog_bus1)
	);

	/* Input reference buffer */
	gf180mcu_fd_sc_mcu9t5v0__clkbuf_4 clk_I (
		.I   (dig_in[0]),
		.Z   (clk_ref),
		.VDD (vdd_3v3),
		.VNW (vdd_3v3),
		.VPW (GND),
		.VSS (GND)
	);

	/* PLL */
	pll pll_I (
		.GND          (GND),
		.VDD          (vdd_3v3),
		.ref          (clk_ref),
		.pfd_force_up (dig_in[4]),
		.pfd_force_dn (dig_in[3]),
		.pfd_ena_n    (dig_in[1]),
		.cp_iref      (ibias0),
		.cp_trim0     (dig_in[17]),
		.cp_trim1     (dig_in[16]),
		.cp_ena_n     (dig_in[2]),
		.out_0        (clk_out[0]),
		.out_90       (clk_out[1]),
		.out_180      (clk_out[2]),
		.out_270      (clk_out[3]),
		.lock_raw     (dig_out[3]),
		.vco_ctrl     (vco_ctrl)
	);

	/* Mux 4 */
	gf180mcu_fd_sc_mcu9t5v0__mux4_2 mux_I (
		.I0  (clk_out[3]),
		.I1  (clk_out[1]),
		.I2  (clk_out[0]),
		.I3  (clk_out[2]),
		.S0  (dig_in[6]),
		.S1  (dig_in[5]),
		.Z   (clk_mux),
		.VDD (vdd_3v3),
		.VNW (vdd_3v3),
		.VPW (GND),
		.VSS (GND)
	);

	/* Dual clock divider */
	div4 div_0_I (
		.GND     (GND),
		.VDD     (vdd_3v3),
		.clk     (clk_out[0]),
		.clk_div (dig_out[1])
	);

	div4 div_m_I (
		.GND     (GND),
		.VDD     (vdd_3v3),
		.clk     (clk_mux),
		.clk_div (dig_out[0])
	);

	assign dig_out[2] = clk_ref;

	/* Divide by 8 */
	clk_div8 div8_I (
		.GND     (GND),
		.VDD     (vdd_3v3),
		.clk_in  (clk_out[1]),
		.clk_out (dig_out[4])
	);

	/* Output buffer */
	testbuffer buf_vco_ctrl_I (
		.vss    (GND),
		.vdd    (vdd_3v3),
		.in     (vco_ctrl),
		.bias   (ibias1),
		.out    (analog_bus2),
	);

	/* Tie-off */
	assign dig_out[11:5] = {7{dig_in[7]}};

	/* Single ground */
	assign GND = vss_5v0;
	assign GND = vss_3v3;

endmodule /* slot_15 */


module div4 (
	input  wire GND,
	input  wire VDD,
	input  wire clk,
	output wire clk_div
);

	wire o0;
	wire d0;
	wire d1;

	gf180mcu_fd_sc_mcu9t5v0__dffq_2 ff0_I (
		.D   (d0),
		.CLK (clk),
		.Q   (o0),
		.VDD (VDD),
		.VNW (VDD),
		.VPW (GND),
		.VSS (GND)
	);

	gf180mcu_fd_sc_mcu9t5v0__inv_2 inv0_I (
		.I   (o0),
		.ZN  (d0),
		.VDD (VDD),
		.VNW (VDD),
		.VPW (GND),
		.VSS (GND)
	);

	gf180mcu_fd_sc_mcu9t5v0__dffq_2 ff1_I (
		.D   (d1),
		.CLK (o0),
		.Q   (clk_div),
		.VDD (VDD),
		.VNW (VDD),
		.VPW (GND),
		.VSS (GND)
	);

	gf180mcu_fd_sc_mcu9t5v0__inv_2 inv1_I (
		.I   (clk_div),
		.ZN  (d1),
		.VDD (VDD),
		.VNW (VDD),
		.VPW (GND),
		.VSS (GND)
	);

endmodule /* div4 */
