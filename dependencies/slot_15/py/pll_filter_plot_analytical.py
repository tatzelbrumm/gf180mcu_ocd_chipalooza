#!/usr/bin/env python3

#
# Plot filter response using analytical solution
#
# Copyright (c) 2026 Sylvain Munaut
# SPDX-License-Identifier: GPL-3.0-or-later
#

import math
import numpy as np
import matplotlib.pyplot as plt


# Helpers to deal with impedances and voltage dividers

def Z_ser(a,b):
	return a + b

def Z_par(a,b):
	return 1 / ((1/a) + (1/b))

def V_div(top,bot):
	return bot / (top + bot)


# Filter response

def filter_response(f, Icp, Kvco, N, Rs, Cs, Cp, R3=0, C3=None):
	s = 1j * math.tau * f

	# 2nd order base
	Z_Cs = 1 / (s * Cs)
	Z_Cp = 1 / (s * Cp)
	Z_2nd = Z_par(Z_ser(Rs, Z_Cs), Z_Cp)

	# Add 3rd order if C3 is specified
	if C3 is not None:
		Z_C3 = 1 / (s * C3)
		H_lf = Z_par(Z_2nd, Z_ser(Z_C3,R3)) * V_div(R3, Z_C3)
	else:
		H_lf = Z_2nd

	# Finalize open-loop response
	h_ol = Icp * H_lf * Kvco / (s * N)

	return h_ol


# Main bode plot

if __name__ == "__main__":

	# Component values
	Icp = 10e-6    # 10 uA
	Kvco = 177e6   # 177 MHz/V
	N = 4          # Divider ratio
	Rs = 25e3      # 25 kOhms
	Cs = 10e-12    # 10 pF
	Cp = 0.50e-12  # 0.50 pF
	C3 = 0.25e-12  # 0.25 pF
	R3 = 35e3      # 35 kOhms

	# Frequency range: 1 kHz to 1 GHz
	freq = np.logspace(3, 9, 1000)

	# Calculate filter response
	resp = filter_response(freq, Icp, Kvco, N, Rs, Cs, Cp, R3, C3)

	# Convert to dB + unwrapped phase for Bode plot
	mag_dB  = 20 * np.log10(abs(resp))
	phase_deg = np.rad2deg(np.unwrap(np.angle(resp)))

	# Find cross-over frequency and phase margin
	idx_0db = np.argmin(np.abs(mag_dB))

	freq_0db = freq[idx_0db]
	phase_0db = phase_deg[idx_0db]

	print(f"  Frequency    : {freq_0db/1e6:.4f} MHz")
	print(f"  Phase Margin : {180 + phase_0db:.2f} deg")

	# Bode plot
	fig, ax1 = plt.subplots(figsize=(10, 5))

		# Left: Magnitude
	color_mag = "tab:blue"
	ax1.set_xscale("log")
	ax1.set_xlabel("Frequency (Hz)", fontsize=11)
	ax1.set_ylabel("Magnitude (dB)", color=color_mag, fontsize=11)
	(line1,) = ax1.plot(
		freq, mag_dB, color=color_mag, linewidth=2, label="Magnitude (dB)"
	)
	ax1.tick_params(axis="y", labelcolor=color_mag)
	ax1.grid(True, which="both", linestyle="--", alpha=0.5)

		# Right: Continuous Phase
	ax2 = ax1.twinx()  # Instantiate a second y-axis that shares the same x-axis
	color_phase = "tab:orange"
	ax2.set_ylabel("Phase (deg)", color=color_phase, fontsize=11)
	(line2,) = ax2.plot(
		freq,
		phase_deg,
		color=color_phase,
		linestyle="--",
		linewidth=2,
		label="Phase (deg)",
	)
	ax2.tick_params(axis="y", labelcolor=color_phase)

		# Legend
	lines = [line1, line2]
	labels = [l.get_label() for l in lines]
	ax1.legend(lines, labels, loc="lower left", framealpha=0.9)

	plt.title("PLL Open-Loop Response", fontsize=12)
	plt.tight_layout()
	plt.show()
