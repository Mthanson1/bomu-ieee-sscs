# ============================================================================
# via_stack.tcl -- centered m1<->m4 via stack for TT tile power/pin routing
#
# Usage:
#   source via_stack.tcl        ;# once per Magic session
#   <position the cursor box where you want the stack CENTER>
#   m4pad                       ;# full stack: m1+m2+m3+m4 pads + via1+via2+via3
#   m4pad3                      ;# partial:    m3+m4 pad + via3 only (land in m3)
#   m4bus                       ;# BOX-SIZED stack: m1..m4 fill the cursor box,
#                               ;#   via1/2/3 auto-arrayed inside -> high current
#
# Concentric on the current box CENTER, so a rough box or a single click works.
# Sizes are SKY130A DRC-min (via cuts per the ask: via1 0.26, via2 0.28,
# via3 0.32); bump the config vars if your rule deck differs.
# ============================================================================

# --== config (microns) ==--
# NB: these are the painted-box sizes; Magic regenerates the actual GDS cuts at
# the sky130 tech size (via1 0.15, via2/3 0.20) regardless, so the exact value
# here is not DRC-critical. Keep boxes >= one tech cut so a cut is placed.
set ::vs(via1)   0.26      ;# via1 cut box (m1<->m2)
set ::vs(via2)   0.28      ;# via2 cut box (m2<->m3)
set ::vs(via3)   0.32      ;# via3 cut box (m3<->m4)
set ::vs(encl1)  0.03      ;# m1/m2 enclosure of via1
set ::vs(encl2)  0.06      ;# m2/m3 enclosure of via2
set ::vs(encl3)  0.065     ;# m3/m4 enclosure of via3
set ::vs(mcon)   0.17      ;# mcon cut (li<->m1), GDS "mcon" / magic "viali"
set ::vs(enclc)  0.06      ;# li & m1 enclosure of mcon
set ::vs(iu2um)  0.005     ;# internal units -> microns (magscale 1 2, 200 iu/um)

# metal pad sides: each metal must enclose BOTH the via below and above it,
# and m3/m4 must also clear the 0.24 um^2 min-area rule.
#   pm1 = via1 + 2*encl1                                  = 0.32
#   pm2 = max(via1+2*encl1, via2+2*encl2)                 = 0.40
#   pm3 = max(via2+2*encl2, via3+2*encl3, sqrt(0.24))     = 0.50
#   pm4 = max(via3+2*encl3, sqrt(0.24))                   = 0.50
set ::vs(pm1) [expr {$::vs(via1)+2*$::vs(encl1)}]
set ::vs(pm2) [expr {max($::vs(via1)+2*$::vs(encl1), $::vs(via2)+2*$::vs(encl2))}]
set ::vs(pm3) 0.50
set ::vs(pm4) 0.50

# --== box center in microns ==--
proc vs_center {} {
    set b [box values]                       ;# {llx lly urx ury} in iu
    set cx [expr {([lindex $b 0]+[lindex $b 2])*0.5*$::vs(iu2um)}]
    set cy [expr {([lindex $b 1]+[lindex $b 3])*0.5*$::vs(iu2um)}]
    return [list $cx $cy]
}

# --== paint a square of side $side (um) centered at (cx,cy), on $layers ==--
proc vs_square {cx cy side layers} {
    set h [expr {$side*0.5}]
    box position [expr {$cx-$h}]um [expr {$cy-$h}]um
    box size     ${side}um ${side}um
    foreach L $layers { paint $L }
}

# --== full m1<->m4 stack: m1/m2/m3/m4 pads + via1/via2/via3 ==--
proc m4pad {} {
    lassign [vs_center] cx cy
    tech unlock *
    vs_square $cx $cy $::vs(pm1)  {m1}
    vs_square $cx $cy $::vs(pm2)  {m2}
    vs_square $cx $cy $::vs(pm3)  {m3}
    vs_square $cx $cy $::vs(pm4)  {m4}
    vs_square $cx $cy $::vs(via1) {via1}
    vs_square $cx $cy $::vs(via2) {via2}
    vs_square $cx $cy $::vs(via3) {via3}
    tech revert
    puts "m4pad  @ ([format %.3f $cx], [format %.3f $cy]) um  \
via1=$::vs(via1) via2=$::vs(via2) via3=$::vs(via3)  \
pads m1=$::vs(pm1) m2=$::vs(pm2) m3=$::vs(pm3) m4=$::vs(pm4)"
}

# --== fill a via layer across [x0,y0,x1,y1] (um), inset by its enclosure.
#      Magic auto-arrays the cuts with DRC-correct spacing.  If the box is too
#      small to array, drop one centered min cut instead. ==--
proc vs_fill {x0 y0 x1 y1 encl cut layer} {
    set ix0 [expr {$x0+$encl}] ; set iy0 [expr {$y0+$encl}]
    set ix1 [expr {$x1-$encl}] ; set iy1 [expr {$y1-$encl}]
    set w [expr {$ix1-$ix0}]   ; set h [expr {$iy1-$iy0}]
    if {$w < $cut || $h < $cut} {
        set cx [expr {($x0+$x1)*0.5}] ; set cy [expr {($y0+$y1)*0.5}]
        set hh [expr {$cut*0.5}]
        box position [expr {$cx-$hh}]um [expr {$cy-$hh}]um
        box size ${cut}um ${cut}um
    } else {
        box position ${ix0}um ${iy0}um
        box size ${w}um ${h}um
    }
    paint $layer
}

# --== box-sized m1<->m4 stack: metals fill the cursor box exactly, via1/2/3
#      arrayed inside -> as much via current capacity as the box allows ==--
proc m4bus {} {
    set b [box values]
    set u $::vs(iu2um)
    set x0 [expr {[lindex $b 0]*$u}] ; set y0 [expr {[lindex $b 1]*$u}]
    set x1 [expr {[lindex $b 2]*$u}] ; set y1 [expr {[lindex $b 3]*$u}]
    set w  [expr {$x1-$x0}]          ; set h  [expr {$y1-$y0}]
    tech unlock *
    foreach L {m1 m2 m3 m4} {
        box position ${x0}um ${y0}um ; box size ${w}um ${h}um ; paint $L
    }
    vs_fill $x0 $y0 $x1 $y1 $::vs(encl1) $::vs(via1) via1
    vs_fill $x0 $y0 $x1 $y1 $::vs(encl2) $::vs(via2) via2
    vs_fill $x0 $y0 $x1 $y1 $::vs(encl3) $::vs(via3) via3
    # restore the box to the footprint
    box position ${x0}um ${y0}um ; box size ${w}um ${h}um
    tech revert
    puts "m4bus  @ [format %.3f $x0],[format %.3f $y0] .. [format %.3f $x1],[format %.3f $y1] um  \
(${w} x ${h}) via1/2/3 arrayed"
}

# --== tie m1 down to a guard ring under the cursor box: li + m1 cover the box,
#      mcon (viali) arrayed inside.  The ring's own licon->li already exists, so
#      this only adds the li<->m1 contact.  Keep the box INSIDE the ring's li so
#      the painted li merges with it (same net) and doesn't crowd a neighbour. ==--
proc guardpad {} {
    set b [box values]
    set u $::vs(iu2um)
    set x0 [expr {[lindex $b 0]*$u}] ; set y0 [expr {[lindex $b 1]*$u}]
    set x1 [expr {[lindex $b 2]*$u}] ; set y1 [expr {[lindex $b 3]*$u}]
    set w  [expr {$x1-$x0}]          ; set h  [expr {$y1-$y0}]
    tech unlock *
    foreach L {li m1} {
        box position ${x0}um ${y0}um ; box size ${w}um ${h}um ; paint $L
    }
    vs_fill $x0 $y0 $x1 $y1 $::vs(enclc) $::vs(mcon) mcon
    box position ${x0}um ${y0}um ; box size ${w}um ${h}um
    tech revert
    puts "guardpad @ [format %.3f $x0],[format %.3f $y0] .. [format %.3f $x1],[format %.3f $y1] um  \
(${w} x ${h}) mcon arrayed -> m1"
}

# --== partial m3<->m4 only (e.g. landing a met3 arm into the met4 strap) ==--
proc m4pad3 {} {
    lassign [vs_center] cx cy
    tech unlock *
    vs_square $cx $cy $::vs(pm3)  {m3}
    vs_square $cx $cy $::vs(pm4)  {m4}
    vs_square $cx $cy $::vs(via3) {via3}
    tech revert
    puts "m4pad3 @ ([format %.3f $cx], [format %.3f $cy]) um  via3=$::vs(via3) m3=$::vs(pm3) m4=$::vs(pm4)"
}
