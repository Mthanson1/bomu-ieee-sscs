#!/usr/bin/env bash
# ============================================================================
# run_lvs_tt.sh -- LVS for the Tiny Tapeout tile tt_um_bomu_mthanson1
#   schematic : ip/tt_um_bomu_mthanson1.sch   (this repo, BoMu-tt-sky130a)
#   layout    : ../bomu-ttsky-analog/tt_um_bomu_mthanson1.mag  (TT submission repo)
#
# Run inside IIC-OSIC-TOOLS:
#   docker exec iic-osic-tools_xvnc_uid_1000 bash -lc \
#     'cd /foss/designs/BoMu-tt-sky130a && verify/run_lvs_tt.sh'
#
# NOTE on expected result: "Circuits match uniquely" with ONE residual *property*
# warning -- "M 2 vs 4" on R_B -- which is benign: the sky130 res symbol netlists
# both `mult` and `m`, so netgen counts the parallel multiplier twice. The former
# "a_533" substrate port error was fixed by making bomu_tt's pwell a single solid
# region (see layout/bomu_tt.mag); it no longer appears.
#
# NOTE on extraction: magic 8.3 (r664) segfaults doing a hierarchical extract of
# this tile, so step 2 flattens the tile first (same netlist, no crash).
# ============================================================================
set -e
export PDK=sky130A
ROOT="$(cd "$(dirname "$0")/.." && pwd)"          # .../BoMu-tt-sky130a
TILEDIR="$(cd "$ROOT/../bomu-ttsky-analog" && pwd)"  # TT submission repo
TILE=tt_um_bomu_mthanson1
OUT="$ROOT/verify"
NETGEN_SETUP="$PDK_ROOT/$PDK/libs.tech/netgen/${PDK}_setup.tcl"
mkdir -p "$OUT"

echo "### 1. Netlist schematic (xschem -> $OUT/${TILE}_sch.spice)"
cd "$ROOT"
xschem --rcfile env/.xschemrc -q -s -n -o "$OUT" "ip/$TILE.sch" 2>&1 | grep -vi "INFO\]" || true
# xschem wraps a long .subckt port list with "*+" (comment-continuation) and may
# emit the top as "**.subckt"; promote both so netgen sees ALL ports.
sed -i -e 's/^\*\*\.subckt/.subckt/' -e 's/^\*\*\.ends/.ends/' \
       -e 's/^\*\.subckt/.subckt/'  -e 's/^\*\.ends/.ends/' \
       -e 's/^\*+ /+ /' "$OUT/$TILE.spice"
mv -f "$OUT/$TILE.spice" "$OUT/${TILE}_sch.spice"

echo "### 2. Extract layout (magic -> $OUT/${TILE}_lay.spice)"
cd "$TILEDIR"   # so the tile's relative child paths (bomu_tt, res pcells) resolve
magic -dnull -noconsole -rcfile "$PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc" <<EOF 2>&1 | grep -viE "INFO\]|Extracting|Processing" || true
drc off
crashbackups stop
load $TILE -dereference
# NOTE: magic 8.3 (r664) SEGFAULTs on a *hierarchical* extract of this tile.
# Flattening first routes around the crashing code path and yields the same
# device-level netlist (verified: identical match, no spurious ports).
flatten ${TILE}_flat
load ${TILE}_flat
select top cell
extract all
ext2spice lvs
ext2spice -o $OUT/${TILE}_lay.spice
quit -noprompt
EOF
rm -f "$TILEDIR/${TILE}_flat.ext"   # discard the transient flattened-cell extraction

echo "### 3. Compare (netgen LVS)"
netgen -batch lvs \
  "$OUT/${TILE}_lay.spice ${TILE}_flat" \
  "$OUT/${TILE}_sch.spice $TILE" \
  "$NETGEN_SETUP" \
  "$OUT/${TILE}_lvs.report" 2>&1 | grep -vi "INFO\]" || true

echo
echo "### LVS verdict:"
grep -E "Circuits match|do not match|match uniquely|Final result" "$OUT/${TILE}_lvs.report" | tail -5
echo "(residual property error 'M 2 vs 4' on R_B = benign: res symbol netlists both mult and m.)"
echo "Full report -> verify/${TILE}_lvs.report"

# ---------------------------------------------------------------------------
# HISTORY: the former "a_533" substrate port error was caused by a 1-lambda gap
# that split bomu_tt's pwell into two nodes (only one tied to the VSS tap). Fixed
# by repainting the pwell as a single solid rect to match the clean `bomu` cell:
#   open layout/bomu_tt.mag, then:  box 147 -1620 2280 0 ; paint pwell ; save
# bomu_tt now extracts 7 pins; regenerate the tile GDS if you want it in silicon.
# ---------------------------------------------------------------------------
