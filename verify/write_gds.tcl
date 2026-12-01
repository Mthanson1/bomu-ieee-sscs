# Magic: write the BoMu top cell to GDS for tapeout.
# Run:  CELL=<cell> magic -dnull -noconsole -rcfile env/.magicrc verify/write_gds.tcl
# Produces: tapeout/$CELL.gds.  CELL defaults to "bomu".
set CELL [expr {[info exists ::env(CELL)] ? $::env(CELL) : "bomu"}]
drc off
crashbackups stop
# Work where the .mag cells live so subcells resolve.
cd layout
load $CELL -dereference
select top cell
# Flatten nothing: keep hierarchy, write the sky130 GDS layer map from the tech.
gds write ../tapeout/$CELL.gds
puts "GDS written -> tapeout/$CELL.gds"
quit -noprompt
