`default_nettype none

module tt_um_tnt_gf_exp26c (
    input  wire       VGND,
    input  wire       VDPWR,
    input  wire       VAPWR,
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    inout  wire [7:0] ua,       // analog pins
    input  wire       ena,      // will go high when the design is enabled
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

	/* Signals */
	wire       cp_up_p;
	wire       cp_up_n;
	wire       cp_dn_p;
	wire       cp_dn_n;

	wire       clk_ref;
	wire [3:0] clk_out;
	wire       clk_mux;
	wire       clk_div_0;
	wire       clk_div_m;

	wire       vco_ctrl;

	/* Isolated CP */
	pll_pfd_out out_up_I (
		.GND     (VGND),
		.VDD     (VDPWR),
		.in      (uio_in[6]),
		.disable (uio_in[7]),
		.force   (uio_in[5]),
		.out_p   (cp_up_p),
		.out_n   (cp_up_n)
	);

	pll_pfd_out out_dn_I (
		.GND     (VGND),
		.VDD     (VDPWR),
		.in      (uio_in[7]),
		.disable (uio_in[6]),
		.force   (uio_in[4]),
		.out_p   (cp_dn_p),
		.out_n   (cp_dn_n)
	);

	pll_cp_lvs cp_I (
		.trim0     (uio_in[3]),
		.trim1     (uio_in[2]),
		.iref_in   (ua[3]),
		.ena_n     (uio_in[1]),
		.iref_out  (ua[4]),
		.cp_out    (ua[5]),
		.up_n      (cp_up_n),
		.up_p      (cp_up_p),
		.dn_n      (cp_dn_n),
		.dn_p      (cp_dn_p),
		.GND       (VGND),
		.VDD       (VDPWR)
	);

	/* Input reference buffer */
	gf180mcu_fd_sc_mcu9t5v0__clkbuf_4 clk_I (
		.I   (clk),
		.Z   (clk_ref),
		.VDD (VDPWR),
		.VNW (VDPWR),
		.VPW (VGND),
		.VSS (VGND)
	);

	/* PLL */
	pll pll_I (
		.GND          (VGND),
		.VDD          (VDPWR),
		.ref          (clk_ref),
		.pfd_force_up (ui_in[7]),
		.pfd_force_dn (ui_in[6]),
		.pfd_ena_n    (ui_in[2]),
		.cp_iref      (ua[2]),
		.cp_trim0     (ui_in[5]),
		.cp_trim1     (ui_in[4]),
		.cp_ena_n     (ui_in[3]),
		.out_0        (clk_out[0]),
		.out_90       (clk_out[1]),
		.out_180      (clk_out[2]),
		.out_270      (clk_out[3]),
		.lock_raw     (uo_out[3]),
		.vco_ctrl     (vco_ctrl)
	);

	/* Mux 4 */
	gf180mcu_fd_sc_mcu9t5v0__mux4_2 mux_I (
		.I0  (clk_out[3]),
		.I1  (clk_out[1]),
		.I2  (clk_out[0]),
		.I3  (clk_out[2]),
		.S0  (ui_in[1]),
		.S1  (ui_in[0]),
		.Z   (clk_mux),
		.VDD (VDPWR),
		.VNW (VDPWR),
		.VPW (VGND),
		.VSS (VGND)
	);

	/* Dual clock divider */
	div4 div_0_I (
		.GND     (VGND),
		.VDD     (VDPWR),
		.clk     (clk_out[0]),
		.clk_div (uo_out[1])
	);

	div4 div_m_I (
		.GND     (VGND),
		.VDD     (VDPWR),
		.clk     (clk_mux),
		.clk_div (uo_out[0])
	);

	assign uo_out[2] = clk_ref;

	/* Output buffer */
	testbuffer buf_vco_ctrl_I (
		.vss    (VGND),
		.vdd    (VDPWR),
		.in     (vco_ctrl),
		.bias   (ua[1]),
		.out    (ua[0]),
	);

	/* Unused ties */
	assign uio_out = {8{VGND}};
	assign uio_oe  = {8{VGND}};
	assign uo_out[7:4] = {4{VGND}};

endmodule /* tt_um_tnt_gf_exp26c */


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
