v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {BoMu Tiny Tapeout arrangement-Y top: bomu_tt core + 1.8V->1.2V dropper R_B,} 110 -570 0 0 0.3 0.3 {}
T {1.8V-referenced mirror R_bias, 10k input isolation Rs, i_trim=nbias on ua4.} 110 -550 0 0 0.3 0.3 {}
T {Port/pad map: 
ua0=vinp 
ua1=vinn 
ua2=voutp 
ua3=voutn 
ua4=i_trim(nbias).} 110 -520 0 0 0.25 0.25 {}
N 410 -310 430 -310 {lab=ua2}
N 410 -290 430 -290 {lab=ua3}
N 410 -270 500 -270 {lab=ua4}
N 500 -315 500 -270 {lab=ua4}
N 500 -470 500 -375 {lab=VPWR}
N 320 -470 500 -470 {lab=VPWR}
N 320 -470 320 -450 {lab=VPWR}
N 320 -390 320 -370 {lab=VDD}
N 320 -230 320 -205 {lab=VGND}
N 220 -360 250 -360 {lab=vinp}
N 250 -310 280 -310 {lab=vinp}
N 250 -360 250 -310 {lab=vinp}
N 145 -360 160 -360 {lab=ua0}
N 190 -400 190 -380 {lab=VGND}
N 145 -240 160 -240 {lab=ua1}
N 220 -240 250 -240 {lab=vinn}
N 250 -290 250 -240 {lab=vinn}
N 250 -290 280 -290 {lab=vinn}
N 170 -275 190 -275 {lab=VGND}
N 190 -275 190 -260 {lab=VGND}
N 710 -475 710 -460 {lab=VGND}
N 710 -400 710 -385 {lab=VGND}
N 675 -430 690 -430 {lab=VGND}
N 790 -475 790 -460 {lab=VGND}
N 790 -400 790 -385 {lab=VGND}
N 755 -430 770 -430 {lab=VGND}
N 710 -315 710 -300 {lab=VGND}
N 710 -240 710 -225 {lab=VGND}
N 675 -270 690 -270 {lab=VGND}
N 790 -315 790 -300 {lab=VGND}
N 790 -240 790 -225 {lab=VGND}
N 755 -270 770 -270 {lab=VGND}
C {bomu_tt.sym} 300 -300 0 0 {name=x1}
C {sky130_fd_pr/res_high_po_5p73.sym} 320 -420 0 0 {name=RB
L=3.45
model=res_high_po_5p73
spiceprefix=X
mult=2}
C {devices/lab_pin.sym} 320 -380 0 0 {name=l_rb_m lab=VDD}
C {devices/lab_pin.sym} 300 -420 0 0 {name=l_rb_b lab=VGND}
C {sky130_fd_pr/res_high_po_2p85.sym} 500 -345 0 0 {name=RBIAS
L=16.5
model=res_high_po_2p85
spiceprefix=X
mult=1}
C {devices/lab_pin.sym} 480 -345 0 0 {name=l_rbias_b lab=VGND}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 190 -360 3 1 {name=RINP
L=3.45
model=res_xhigh_po_0p69
spiceprefix=X
mult=1}
C {devices/lab_pin.sym} 190 -400 0 0 {name=l_rinp_b lab=VGND}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 190 -240 1 0 {name=RINN
L=3.45
model=res_xhigh_po_0p69
spiceprefix=X
mult=1}
C {devices/lab_pin.sym} 170 -275 0 0 {name=l_rinn_b lab=VGND}
C {devices/iopin.sym} 145 -360 2 0 {name=P_ua0 lab=ua0}
C {devices/iopin.sym} 145 -240 2 0 {name=P_ua1 lab=ua1}
C {devices/iopin.sym} 430 -310 0 0 {name=P_ua2 lab=ua2}
C {devices/iopin.sym} 430 -290 0 0 {name=P_ua3 lab=ua3}
C {devices/iopin.sym} 500 -270 0 0 {name=P_ua4 lab=ua4}
C {devices/iopin.sym} 500 -470 0 0 {name=P_vpwr lab=VPWR}
C {devices/iopin.sym} 320 -205 1 0 {name=P_vgnd lab=VGND}
C {devices/lab_pin.sym} 250 -360 1 0 {name=l_rb_m1 lab=vinp}
C {devices/lab_pin.sym} 250 -240 3 0 {name=l_rb_m2 lab=vinn}
C {devices/lab_pin.sym} 420 -310 1 0 {name=l_rb_m3 lab=voutp}
C {devices/lab_pin.sym} 420 -290 3 0 {name=l_rb_m4 lab=voutn}
C {sky130_fd_pr/res_high_po_5p73.sym} 710 -430 0 0 {name=RBdum1
L=3.45
model=res_high_po_5p73
spiceprefix=X
mult=2}
C {devices/lab_pin.sym} 710 -475 0 0 {name=l_rbd1t lab=VGND}
C {devices/lab_pin.sym} 710 -385 0 0 {name=l_rbd1b lab=VGND}
C {devices/lab_pin.sym} 675 -430 0 0 {name=l_rbd1w lab=VGND}
C {sky130_fd_pr/res_high_po_5p73.sym} 790 -430 0 0 {name=RBdum2
L=3.45
model=res_high_po_5p73
spiceprefix=X
mult=2}
C {devices/lab_pin.sym} 790 -475 0 0 {name=l_rbd2t lab=VGND}
C {devices/lab_pin.sym} 790 -385 0 0 {name=l_rbd2b lab=VGND}
C {devices/lab_pin.sym} 755 -430 0 0 {name=l_rbd2w lab=VGND}
C {sky130_fd_pr/res_high_po_2p85.sym} 710 -270 0 0 {name=Rbiasdum1
L=16.5
model=res_high_po_2p85
spiceprefix=X
mult=1}
C {devices/lab_pin.sym} 710 -315 0 0 {name=l_rbsd1t lab=VGND}
C {devices/lab_pin.sym} 710 -225 0 0 {name=l_rbsd1b lab=VGND}
C {devices/lab_pin.sym} 675 -270 0 0 {name=l_rbsd1w lab=VGND}
C {sky130_fd_pr/res_high_po_2p85.sym} 790 -270 0 0 {name=Rbiasdum2
L=16.5
model=res_high_po_2p85
spiceprefix=X
mult=1}
C {devices/lab_pin.sym} 790 -315 0 0 {name=l_rbsd2t lab=VGND}
C {devices/lab_pin.sym} 790 -225 0 0 {name=l_rbsd2b lab=VGND}
C {devices/lab_pin.sym} 755 -270 0 0 {name=l_rbsd2w lab=VGND}
