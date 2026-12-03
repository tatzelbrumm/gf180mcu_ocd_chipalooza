# Harness run 10 (session h-harness): quick test build of the slot 16 package, up to gds-prefill

- **Base:** fork branch `absorb-fill10-example` `cd187f2` (Tim's `main` `fd1c3ba` + `parse_config.py` absorb support), fresh scratch clone.
- **Slot 16 package:** `handoff/gf180_cm_slot16` of `claude/h-harness` `50481173` (slot_16 of migration `ec6bbe15`, l2-slot
  `775ceee1`; input pad 75 um, output pad still the 155 um wide version with `absorb=4,4`, its LEF left out).
- **Config edits:** `config/config_s16.diff`. No other change; steps up to `gds-prefill` only.
- **Results** (`RESULTS.md`): chip XOR 0 for slot and pads, 13/13 pad pins reach slot metal, no shared nets, frame
  strips clear. Superseded by run 11 (both pads 75 um, Tim's `main`).
- `gds/`: pre-fill chip GDS, top cell `gf180mcu_ocd_chipalooza`. `logs/`: step logs and probe outputs.
