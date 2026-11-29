#!/usr/bin/env bash
# GDS writer for the BoMu (sky130A) -- run inside IIC-OSIC-TOOLS.
#
# From the host:
#   docker exec iic-osic-tools_xvnc_uid_1000 bash -lc \
#     'cd /foss/designs/BoMu-tt-sky130a && verify/write_gds.sh [CELL|--tt]'
# CELL arg selects the cell (default "bomu"); "--tt" is shorthand for "bomu_tt".
#
set -e
# Force sky130A: the IIC-OSIC-TOOLS container defaults PDK=ihp-sg13g2, so a
# ':=' default would NOT override it. This design is sky130A.
export PDK=sky130A
case "${1:-}" in --tt) CELL=bomu_tt ;; "") CELL=bomu ;; *) CELL="$1" ;; esac
export CELL
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "### Write GDS (magic -> tapeout/$CELL.gds)"
magic -dnull -noconsole -rcfile env/.magicrc verify/write_gds.tcl 2>&1 \
      | grep -viE "INFO\]|read from|Reading|Processing" || true

GDS="tapeout/$CELL.gds"

if [ -s "$GDS" ]; then
  echo
  echo "### GDS written: $GDS ($(du -h "$GDS" | cut -f1))"
else
  echo "### ERROR: $GDS was not produced" >&2
  exit 1
fi
