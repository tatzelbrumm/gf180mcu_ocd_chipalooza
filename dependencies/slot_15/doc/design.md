Full Speed Driver
=================

## Design

The design is a simple trimmable strength, tristate driver with a resistor
in series.

There are 36 branches organized as 26 + 4 + 2 + 2 + 1 + 1.
Nominally 30 branches are active but can be trimmed from 26 to 35.

One of the branch is reserved for a calibration circuit (yet to be designed)
that can automatically select the number of branch to compensate for PVT
variations.

The nominal output impedance is 45 ohm and is split between the intrisic
output resistance of the mosfets and a poly resistor. The exact split along
with the resistor type was picked to minimize temperature dependence with
mosfets varying one way and the resistor the other way with temperature.

Side note: This design is not over voltage compliant ! That is yet to
be evaluated and may unfortunately imply a quite big re-design.


## Testbenches

### `fstx/tb_fstx_top_zout.sch`

This checks the output impedance and I/V curve of the driver.

Section 7.1.1.1 shows expected I/V curves. In summary, nominal
impedance of 45 ohms +- 10%.

The testbench checks that across various load up to the mid-point
using nominal trim and typical models showing very little
dependence to load.

It also checks at a fixed representative voltage point across
temperature sweep, showing very little temperature change.

And finally shows that the trim range is roughly 15%. Given the
resistor manufacturing tolerance if +- 20%, a 15% trim range should
always allow to have a trim value within spec.


### `fstx/tb_fstx_top_dyn.sch`

This checks the dynamic behavior. More specifically :

* Cross over voltage:
  Specification 7.1.2.1 requires `Vcrs` between 1.3V and 2.0V.
  Testbench measures at 1.63V.
* Rise and fall time:
  Specification 7.1.2.1 requires rise and fall time to be between 4ns and
  20ns and also to be matched within 20%.
  Testbench measures both of them at 5ns.
* Control to output delay:
  Not required by spec, purely informational.
  Testbench measures delay is well matched at around 2.8ns.


ESD protection
==============

## Design

The protection against ESD events can only be referenced to ground since
the pads might be subject to voltages higher than VDD during normal operation
so a normal "diodes-to-rail" scheme wouldn't work.

For negative ESD events, a normal diode is used. Sizing is based on both
DRM section 14.4.2 and looking at the ESD structure in the analog pad.

For positive ESD events, clamping is done using a GGNMOS using snapback
behavior. This is based on DRM section 14.4 and section 14.4.1 for sizing.
Specifically a partial gate salicidation variant was chosen for hopefully
more uniform conduction across fingers.

Note that for both of theses, 3.3V devices are used to :
* Limit events to lower clamp voltages since 3.3V devices are used for IO
* Hopefully be better compatible with other/future GF180 variants that
  would only have 3.3V devices.


## Testbenches

### `prot/tb_prot_esd_cap.sch`

This runs a voltage ramp from 0 to 3.3V in 3.3us.

The peak current shown (nominal) is ~ 1.9uA which equates to a capacitance
of 1.9 pF.


PLL
===

Goal of this block is to provide a quadrature 240 MHz clock referenced to an
external 60 MHz source to be used for future transmit and receive blocks.

## Design

### Quadrature VCO

Based on a 4-stage differential delay cell. Tapped at 2 points and a PMOS
comparator converts the internal voltage to full strength output while
minimizing the internal node loading. All very symmetric to maintain phase
quadrature as much as possible.

The control voltage is translated by the classic NMOS stacked on top of a
diode connected NMOS to try and linearize the voltage-to-frequency response
of the VCO.

This alone would reseult in a control voltage that would need to be on
the high side ( ~ 2.5V nominal and 3V at SS corner ), so to avoid putting
too much stress on the charge pump and staying more centered, a source
follower level shifter is implemented and it uses a 10 uA current output
from the charge pump for bias.


### Phase/Frequency Detectors

The actual detector part is a basic text book implementation, using the
foundry 9T track cells. This could be replaced later with smaller/better
implementation but for now it seems to perform just fine.

The `pll_pfd_out` block performs a few functions:
* Add external `force` inputs for debugging
* Add externsl `disable` input to prevent `up` and `dn` to be active at
  once
* Generate a complimentary output that's synchronized
* Buffers output to be able to drive large switches


### Charge Pump

Basic charge pump ... doesn't work well, needs to be better.


### Filter

The filter is a classic 3rd PLL filter.

Values were initially picked following this guide :
https://www.renesas.cn/zh/document/apn/pll-loop-filter-design-and-fine-tuning

And then manually tweaked.

It's implemented here using poly resistors and MOScaps. The latter provide
very high density but need to be biased correctly.

The MOScaps chosen here are accumulation mode NMOS so they should exhibit
capacitance even at low positive voltages. That type was picked for their
wide operating range and because they use majority electron carriers which
should provide good HF ESR.

The expected VCO control voltage should be confortably in the operating zone
of the MOSCaps, so this is not a problem.


## Testbenches

### `tb_vco.sch`

This runs the VCO at a fixed control voltage close to its nominal operating
point. This measures the frequency and the relative phase of each of the
output, more precisely the rising edge position since this will be the
sampling point.


### `tb_vco_sweep.sch`

This runs the VCO at various control voltage and records the resulting
output frequency along with the tail current. This allows to plot the
VCO response both directly to the control voltage and indirectly to the
tail current.


### `tb_pll_pfd.sch`

This feeds two slightly off beat frequencies in the PFD to monitor
proper output.


### `tb_pll_pfd_out.sch`

This tests the output block to validate the output is complimentary and
well time aligned. It also allows to check the delay between input and
output.


### `tb_pll_cp.sch`

Basic testbench for the charge pump, integrating the output charge over
time. This shows the spikes at turn on of the current sources because
of accumulated charges at the intermediate node.


### `tb_pll_filter.sch`

This testbench measure the loop bandwidth and phase margin. It is to be
compared to expected theoritical values from the python script
`py/pll_filter_plot_analytical.py` which computes the ideal response.

It's important for the AC analysis to be correct that the DC operating
point is close to reality because the filter uses MOScaps and the
capacitance of those depends on the bias.

The filter output is connected to the `vco_ctrl` block to simulate the
load as accurately as possible.

The current testbench tests the loop until the voltage control input
of the VCO. Maybe it would be better to consider the VCO to have a
current input and include the `vco_ctrl` (and any future voltage
shifter) in this test bench as well to account for them in the
phase margin measurement.


### `tb_pll.sch`

Top level test bench for the PLL.

Runs it with one reference frequency for 5 us to track initial lock then
steps to a different reference source to check reaction to step.

