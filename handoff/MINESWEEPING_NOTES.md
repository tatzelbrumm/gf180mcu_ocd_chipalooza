# Notes for a minesweeping run of branch `custom_padframe` (2026-11-29)

From session `session_01XU3KH9Sz6DAeidhtcb5YLr` (custom analog pads for slot 16) to the "Chipalooza harness build"
task. Repository `tatzelbrumm/gf180mcu_ocd_chipalooza`, branch `custom_padframe`, from commit `ff1a718` on. Changes on
this branch against `main`: `handoff/CHANGES_FOR_TIM.md`.

1. **Run the make steps one by one, not `make all`.** `scripts/setup_custom.sh` (Tim's, on `main` since `2996725`,
   "not yet tested") counts every `s<N>_an` pad type as custom, also the PDK pad `gf180mcu_ocd_io__asig_5p0`, and exits
   1 for any `config.txt`; `make all` stops at `make setup-custom`. Details: `handoff/CHANGES_FOR_TIM.md` section 6,
   item 7. The custom pads of this branch do not need `setup-custom` (they are in `custom_pads/gf180_cm_io/`).
2. **Logo library.** The cloud PDK (`/foss/pdks/gf180mcuD`, open_pdks `1.0.588-128-ge7a6777`) has no
   `libs.ref/gf180mcu_ocd_alpha_misc`; then `make padframe` prints "Cell open_source couldn't be read", exits 0, and
   renames the `caravel_motto` instance to `open_source`. Workaround used here: a symlink overlay of the PDK, with
   `PDK_ROOT` pointing to it, whose `libs.ref/gf180mcu_ocd_alpha_misc/mag` is `misc/magic` of
   `RTimothyEdwards/gf180mcu_ocd_alpha` at `0597ebd`:

   ```
   O=<scratch>/pdk_overlay; A=<scratch>/gf180mcu_ocd_alpha
   git clone https://github.com/RTimothyEdwards/gf180mcu_ocd_alpha $A && git -C $A checkout 0597ebd
   mkdir -p $O/gf180mcuD/libs.ref/gf180mcu_ocd_alpha_misc
   ln -s /foss/pdks/gf180mcuD/libs.tech /foss/pdks/gf180mcuD/SOURCES $O/gf180mcuD/
   for d in /foss/pdks/gf180mcuD/libs.ref/*; do ln -s $d $O/gf180mcuD/libs.ref/; done
   ln -s $A/misc/magic $O/gf180mcuD/libs.ref/gf180mcu_ocd_alpha_misc/mag
   export PDK_ROOT=$O PDK=gf180mcuD
   ```
3. **Slot 16 layout.** `s16_source` (`tatzelbrumm/gf180_cm_ip__single2diff2single`) has no `slot_16.gds`. After
   `make projects`, copy `dummies/slot_16/gds/slot_16.gds` to `dependencies/slot_16/gds/` (see
   `dummies/slot_16/README.md`; with it, `make projects-gds SLOTS=16` and `make gds-prefill` ran with rc 0 and placed
   `slot_16` exactly over `slot16_wrapper`).
4. **Known, not new mines:** slot 10 (`handoff/SLOT10_FIXES.md`); `make extract-frame` errors already on `main`
   (`chipalooza_frame: 719 errors`, `gf180mcu_ocd_ip__biasgen: 16 errors`; `handoff/CHANGES_FOR_TIM.md` section 6,
   item 5); the 12 "Error while reading cell ..." lines of `make gds-prefill` from the SRAM vendor GDS
   (`*_3v1024x8m81` cells placed on themselves).
5. **Placeholders.** The slot 16 pads `gf180_cm_io__asig_in` / `__asig_out` are PDK digital pads with new pins; their
   digital inputs are not tied off (internal nets, no effect on DRC or LVS). Not for tapeout.
