#!/bin/bash
# SPDX-License-Identifier: Apache-2.0
# Build a PDK overlay whose gf180mcu_ocd_io/mag is the TOP-LEVEL magic/*.mag of the repository RTimothyEdwards/gf180mcu_ocd_io
# https://github.com/RTimothyEdwards/gf180mcu_ocd_io (a checkout you give), everything else of the library
# (gds, lef, spice, lib, verilog, xschem) stays as in the base overlay. Does not touch the base overlay.
# usage: build_overlay_ocd_io_mag.sh <base PDK_ROOT> <gf180mcu_ocd_io checkout> <new PDK_ROOT>
set -euo pipefail
base=$1; up=$2; new=$3
[ -d "$base/gf180mcuD/libs.ref" ] && [ -d "$up/magic" ] && [ ! -e "$new" ] || { echo "bad arguments or $new exists"; exit 2; }
cp -a "$base" "$new"
lib="$new/gf180mcuD/libs.ref/gf180mcu_ocd_io"
real=$(readlink -f "$lib")
rm "$lib"; mkdir "$lib"
for d in "$real"/*; do [ "$(basename "$d")" = mag ] || ln -s "$d" "$lib/$(basename "$d")"; done
mkdir "$lib/mag"
cp "$up"/magic/*.mag "$lib/mag/"            # top-level only (5-metal-layer cells); 3lm/ 4lm/ are not copied
echo "source repository RTimothyEdwards/gf180mcu_ocd_io, commit: $(git -C "$up" rev-parse HEAD)" > "$lib/mag/SOURCE_COMMIT.txt"
echo "built $new: $(ls "$lib/mag"/*.mag | wc -l) mag files (base had $(ls "$real/mag" | wc -l))"
