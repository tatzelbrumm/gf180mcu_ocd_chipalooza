v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -160 -40 -160 -20 {lab=GND}
N -160 -120 -160 -100 {lab=VDD}
N -160 -40 -160 -20 {lab=GND}
N -60 -40 -60 -20 {lab=GND}
N -60 -40 -60 -20 {lab=GND}
N 40 -160 60 -160 {lab=VDD}
N 40 -180 40 -160 {lab=VDD}
N 40 -100 60 -100 {lab=GND}
N 40 -100 40 -80 {lab=GND}
N -60 -120 -60 -100 {lab=#net1}
N -60 -120 60 -120 {lab=#net1}
N -60 -160 -60 -140 {lab=#net2}
N -60 -240 -60 -220 {lab=VDD}
N -60 -140 60 -140 {lab=#net2}
C {devices/title.sym} -480 70 0 0 {name=l1 author="Sylvain Munaut"}
C {devices/code.sym} -510 -130 0 0 {name=SIMULATION
only_toplevel=false
value="
* Include save file to save all MOS params
.include "tb_vco_sweep.save"

* Set initial condition to help oscillation start quickly in simulation
.ic v(x1.s0_p)=0
.ic v(x1.s0_n)=3

.control
  * Save everything
  save all

  * OP for back annotation
  op
  write tb_vco_sweep.raw

  * Switch active context back to the global plot
  setplot const

  * Sweep parameters
  let ctl_start = 0.2
  let ctl_stop  = 3.0
  let ctl_step  = 0.025

  * Result vectors
  let n_steps    = ((ctl_stop - ctl_start) / ctl_step) + 1
  let ctl_axis   = vector(n_steps)
  let itail_axis = vector(n_steps)
  let freq_axis  = vector(n_steps)

  * Target frequency index
  let tgt_idx    = -1;

  * Sweep it !
  let i = 0
  let ctl_cur = ctl_start
  let t_meas = 500n

  while i < n_steps
    * Setup Vctl and run
    alter v2 ctl_cur
    tran 10p $&t_meas

    * Measure period
    meas tran t_period trig v(out_ph0) val=1.65 rise=7 targ v(out_ph0) val=1.65 rise=8

    * Next measure length
    let t_meas = t_period * 12

    * Store result
    let ctl_axis[i] = ctl_cur
    let itail_axis[i] = mean(@m.x1.x7.xm2.m0[id])
    let freq_axis[i] = 1 / t_period

    * Did we find target frequency ?
    if (tgt_idx < 0) & ((1 / t_period) > 240Meg)
      let tgt_idx = i
    end

    * Next !
    let ctl_cur = ctl_cur + ctl_step
    let i = i + 1

    * Free memory
    destroy
  end

  * Switch active context back to the global plot
  setplot const

  * Results
  plot freq_axis vs ctl_axis

  * Print interpolated control voltage, current and sensitivities
  let s_vctl  = (freq_axis[tgt_idx] - freq_axis[tgt_idx-1]) / (ctl_axis[tgt_idx] - ctl_axis[tgt_idx-1])
  let s_itail = (freq_axis[tgt_idx] - freq_axis[tgt_idx-1]) / (itail_axis[tgt_idx] - itail_axis[tgt_idx-1])

  let tgt_vctl  = ctl_axis[tgt_idx-1] + (240Meg - freq_axis[tgt_idx-1]) / s_vctl
  let tgt_itail = itail_axis[tgt_idx-1] + (240Meg - freq_axis[tgt_idx-1]) / s_itail

  print s_vctl
  print s_itail
  print tgt_vctl
  print tgt_itail

  * Save results
  write "tb_vco_sweep_curve.raw" ctl_axis itail_axis freq_axis
.endc


.end
"}
C {devices/vsource.sym} -160 -70 0 0 {name=V1 value=3.3 savecurrent=false}
C {devices/code.sym} -370 -130 0 0 {name=TT_MODELS
only_toplevel=true
value="
.include design.ngspice
.lib sm141064.ngspice typical
"
spice_ignore=false}
C {vdd_loc.sym} -160 -120 0 0 {name=l2 lab=VDD}
C {gnd_loc.sym} -160 -20 0 0 {name=l3 lab=GND}
C {devices/vsource.sym} -60 -70 0 0 {name=V2 value=1.48 savecurrent=false}
C {gnd_loc.sym} -60 -20 0 0 {name=l30 lab=GND}
C {devices/lab_wire.sym} 360 -100 0 1 {name=p32 sig_type=std_logic lab=out_ph270
}
C {devices/lab_wire.sym} 360 -140 0 1 {name=p33 sig_type=std_logic lab=out_ph90
}
C {devices/lab_wire.sym} 360 -120 0 1 {name=p16 sig_type=std_logic lab=out_ph180
}
C {devices/lab_wire.sym} 360 -160 0 1 {name=p17 sig_type=std_logic lab=out_ph0
}
C {pll/vco.sym} 210 -130 0 0 {name=x1}
C {gnd_loc.sym} 40 -80 0 0 {name=l4 lab=GND}
C {vdd_loc.sym} 40 -180 0 0 {name=l5 lab=VDD}
C {vdd_loc.sym} -60 -240 0 0 {name=l10 lab=VDD}
C {devices/isource.sym} -60 -190 0 0 {name=I0 value=10u}
