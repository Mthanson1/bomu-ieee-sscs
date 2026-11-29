# Magic: device-only (LVS) extraction of the BoMu top cell.
# Run:  CELL=<cell> magic -dnull -noconsole -rcfile env/.magicrc verify/ext_lvs.tcl
# Produces: verify/$CELL_lay.spice  (no parasitics, for netgen LVS). CELL defaults to "bomu".
set CELL [expr {[info exists ::env(CELL)] ? $::env(CELL) : "bomu"}]
drc off
crashbackups stop
# Work where the .mag cells live so subcells resolve.
cd layout
load $CELL -dereference
select top cell
extract no all
extract do local
extract unique
extract all
# Device-only netlist: no parasitic R/C.
ext2spice lvs
ext2spice -o ../verify/${CELL}_lay.spice
puts "LVS extraction done -> verify/${CELL}_lay.spice"
quit -noprompt
