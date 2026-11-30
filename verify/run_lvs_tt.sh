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
# NOTE on expected result: "Netlists match uniquely" with ONE residual port
# ("no matching pin: a_533_...") -- the core's pwell/substrate tie extracts as a
# bulk node that ties to VGND only at the tile. It is a benign well-tie artifact
# (substrate is globally VGND); the device graph matches uniquely. See the
# comment block at the bottom for how to drive it to a fully-clean match.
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
select top cell
extract no all
extract do local
extract unique
extract all
ext2spice lvs
ext2spice -o $OUT/${TILE}_lay.spice
quit -noprompt
EOF

echo "### 3. Compare (netgen LVS)"
netgen -batch lvs \
  "$OUT/${TILE}_lay.spice $TILE" \
  "$OUT/${TILE}_sch.spice $TILE" \
  "$NETGEN_SETUP" \
  "$OUT/${TILE}_lvs.report" 2>&1 | grep -vi "INFO\]" || true

echo
echo "### LVS verdict:"
grep -E "Circuits match|do not match|match uniquely|Final result" "$OUT/${TILE}_lvs.report" | tail -5
echo "(residual 'no matching pin: a_533_*' = benign substrate well-tie; see header.)"
echo "Full report -> verify/${TILE}_lvs.report"

# ---------------------------------------------------------------------------
# To reach a *fully* clean match (optional), tie the core bulk to VSS so the
# layout bomu_tt extracts 7 pins (no substrate port). Do it INTERACTIVELY in
# the Magic GUI (a pwell=VSS label segfaults -dnull batch extraction):
#   open ../BoMu-tt-sky130a/layout/bomu_tt.mag, then:
#     box 10um 10um 10.5um 10.5um ; label VSS   ;# on the pwell under the core
#   save, regenerate the tile GDS, and re-run this script.
# ---------------------------------------------------------------------------
