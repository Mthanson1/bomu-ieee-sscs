# Magic: DRC the BoMu GDS against the sky130A rule deck.
# Run:  CELL=<cell> magic -dnull -noconsole -rcfile env/.magicrc verify/drc.tcl
# Reads tapeout/$CELL.gds fresh (as-shipped geometry) and reports DRC errors.
# CELL defaults to "bomu"; the verify/*.sh drivers export it (e.g. CELL=bomu_tt).
set CELL [expr {[info exists ::env(CELL)] ? $::env(CELL) : "bomu"}]
crashbackups stop
drc on
drc euclidean on
gds read tapeout/$CELL.gds
load $CELL -dereference
select top cell
drc check
drc catchup
puts "=== DRC error tiles per cell ==="
drc count
set n [drc list count total]
puts "TOTAL DRC ERROR COUNT: $n"
quit -noprompt
