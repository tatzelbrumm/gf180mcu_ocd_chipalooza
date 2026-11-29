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

	/* Full Speed transmit test */
	fstx_test fstx[0:1] (
		.DVSS    (GND),
		.DVDD    (vdd_3v3),
		.d       ({dig_in[3], dig_in[0]}),
		.oe      ({dig_in[2], dig_in[1]}),
		.cal_d   (dig_in[5]),
		.cal_oe  (dig_in[4]),
		.trim0   (dig_in[9]),
		.trim1   (dig_in[8]),
		.trim2   (dig_in[7]),
		.trim3   (dig_in[6]),
		.out     (s15_an),
		.cal_out (cal)
	);

	/* Analog muxing */
	asw_5v0 asw_0[5:0] (
		.VGND  (GND),
		.VDPWR (vdd_3v3),
		.VAPWR (vdd_5v0),
		.ctrl  (dig_in[15:10]),
		.a0    ({vdd_3v3, GND, s15_an[1], s15_an[0], cal[1], cal[0]}),
		.a1    (analog_bus0)
	);

	asw_5v0 asw_1[0:1] (
		.VGND  (GND),
		.VDPWR (vdd_3v3),
		.VAPWR (vdd_5v0),
		.ctrl  (dig_in[11:10]),
		.a0    ({cal[1], cal[0]}),
		.a1    (analog_bus1)
	);

	/* Single ground */
	assign GND = vss_5v0;
	assign GND = vss_3v3;

endmodule /* slot_15 */
