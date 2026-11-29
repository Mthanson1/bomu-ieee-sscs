#!/usr/bin/env bash
# LVS driver for the BoMu (sky130A) -- run inside IIC-OSIC-TOOLS.
#
# From the host:
#   docker exec iic-osic-tools_xvnc_uid_1000 bash -lc \
#     'cd /foss/designs/BoMu-tt-sky130a && verify/run_lvs.sh [CELL|--tt]'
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
NETGEN_SETUP="$PDK_ROOT/$PDK/libs.tech/netgen/${PDK}_setup.tcl"

echo "### 1. Netlist schematic (xschem -> verify/${CELL}_sch.spice)"
xschem --rcfile env/.xschemrc -q -s -n -x --tcl "set top_subckt 1" \
       -o verify ip/$CELL.sch 2>&1 | grep -vi "INFO\]" || true
mv -f verify/$CELL.spice verify/${CELL}_sch.spice
# xschem writes the top wrapper as '**.subckt' (a comment, so ngspice ignores
# it during simulation). netgen wants a real .subckt, so promote it for LVS.
sed -i 's/^\*\*\.subckt/.subckt/; s/^\*\*\.ends/.ends/' verify/${CELL}_sch.spice

echo "### 2. Extract layout (magic -> verify/${CELL}_lay.spice)"
magic -dnull -noconsole -rcfile env/.magicrc verify/ext_lvs.tcl 2>&1 \
      | grep -viE "INFO\]|read from|Extracting|Processing" || true

echo "### 3. Compare (netgen LVS)"
netgen -batch lvs \
  "verify/${CELL}_lay.spice $CELL" \
  "verify/${CELL}_sch.spice $CELL" \
  "$NETGEN_SETUP" \
  verify/${CELL}_lvs.report 2>&1 | grep -vi "INFO\]" || true

echo
echo "### LVS verdict:"
grep -E "Circuits match|do not match|uniquely|Netlists" verify/${CELL}_lvs.report | tail -5
echo "Full report -> verify/${CELL}_lvs.report"
