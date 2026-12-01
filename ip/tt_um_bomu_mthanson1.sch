v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {BoMu Tiny Tapeout arrangement-Y top: bomu_tt core + 1.8V->1.2V dropper R_B,} 110 -570 0 0 0.3 0.3 {}
T {1.8V-referenced mirror R_bias, 10k input isolation Rs, i_trim=nbias on ua2.} 110 -550 0 0 0.3 0.3 {}
T {Port/pad map (matches as-built layout):
ua0=voutn
ua1=voutp
ua2=i_trim(nbias)
ua3=vinn
ua4=vinp.} 110 -520 0 0 0.25 0.25 {}
N 410 -310 430 -310 {lab=ua[1]}
N 410 -290 430 -290 {lab=ua[0]}
N 410 -270 500 -270 {lab=ua[2]}
N 500 -315 500 -270 {lab=ua[2]}
N 500 -470 500 -375 {lab=VPWR}
N 320 -470 500 -470 {lab=VPWR}
N 320 -470 320 -450 {lab=VPWR}
N 320 -390 320 -370 {lab=VDD}
N 320 -230 320 -205 {lab=VGND}
N 220 -360 250 -360 {lab=vinp}
N 250 -310 280 -310 {lab=vinp}
N 250 -360 250 -310 {lab=vinp}
N 145 -360 160 -360 {lab=ua[4]}
N 190 -400 190 -380 {lab=VGND}
N 145 -240 160 -240 {lab=ua[3]}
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
L=8.21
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
L=3.26
model=res_xhigh_po_0p69
spiceprefix=X
mult=1}
C {devices/lab_pin.sym} 190 -400 0 0 {name=l_rinp_b lab=VGND}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 190 -240 1 0 {name=RINN
L=3.26
model=res_xhigh_po_0p69
spiceprefix=X
mult=1}
C {devices/lab_pin.sym} 170 -275 0 0 {name=l_rinn_b lab=VGND}
C {devices/iopin.sym} 145 -360 2 0 {name=P_ua4 lab=ua[4]}
C {devices/iopin.sym} 145 -240 2 0 {name=P_ua3 lab=ua[3]}
C {devices/iopin.sym} 430 -310 0 0 {name=P_ua1 lab=ua[1]}
C {devices/iopin.sym} 430 -290 0 0 {name=P_ua0 lab=ua[0]}
C {devices/iopin.sym} 500 -270 0 0 {name=P_ua2 lab=ua[2]}
C {devices/iopin.sym} 500 -470 0 0 {name=P_vpwr lab=VPWR}
C {devices/iopin.sym} 320 -205 1 0 {name=P_vgnd lab=VGND}
C {devices/lab_pin.sym} 250 -360 1 0 {name=l_rb_m1 lab=vinp}
C {devices/lab_pin.sym} 250 -240 3 0 {name=l_rb_m2 lab=vinn}
C {devices/lab_pin.sym} 420 -310 1 0 {name=l_rb_m3 lab=voutp}
C {devices/lab_pin.sym} 420 -290 3 0 {name=l_rb_m4 lab=voutn}
C {sky130_fd_pr/res_high_po_5p73.sym} 710 -430 0 0 {name=RBdum1
L=8.21
model=res_high_po_5p73
spiceprefix=X
mult=2}
C {devices/lab_pin.sym} 710 -475 0 0 {name=l_rbd1t lab=VGND}
C {devices/lab_pin.sym} 710 -385 0 0 {name=l_rbd1b lab=VGND}
C {devices/lab_pin.sym} 675 -430 0 0 {name=l_rbd1w lab=VGND}
C {sky130_fd_pr/res_high_po_5p73.sym} 790 -430 0 0 {name=RBdum2
L=8.21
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
C {devices/iopin.sym} 1400 -800 0 0 {name=P_ua_5 lab=ua[5]}
C {devices/iopin.sym} 1400 -780 0 0 {name=P_ua_6 lab=ua[6]}
C {devices/iopin.sym} 1400 -760 0 0 {name=P_ua_7 lab=ua[7]}
C {devices/iopin.sym} 1400 -740 0 0 {name=P_clk lab=clk}
C {devices/iopin.sym} 1400 -720 0 0 {name=P_ena lab=ena}
C {devices/iopin.sym} 1400 -700 0 0 {name=P_rst_n lab=rst_n}
C {devices/iopin.sym} 1400 -680 0 0 {name=P_ui_in_0 lab=ui_in[0]}
C {devices/iopin.sym} 1400 -660 0 0 {name=P_ui_in_1 lab=ui_in[1]}
C {devices/iopin.sym} 1400 -640 0 0 {name=P_ui_in_2 lab=ui_in[2]}
C {devices/iopin.sym} 1400 -620 0 0 {name=P_ui_in_3 lab=ui_in[3]}
C {devices/iopin.sym} 1400 -600 0 0 {name=P_ui_in_4 lab=ui_in[4]}
C {devices/iopin.sym} 1400 -580 0 0 {name=P_ui_in_5 lab=ui_in[5]}
C {devices/iopin.sym} 1400 -560 0 0 {name=P_ui_in_6 lab=ui_in[6]}
C {devices/iopin.sym} 1400 -540 0 0 {name=P_ui_in_7 lab=ui_in[7]}
C {devices/iopin.sym} 1400 -520 0 0 {name=P_uio_in_0 lab=uio_in[0]}
C {devices/iopin.sym} 1400 -500 0 0 {name=P_uio_in_1 lab=uio_in[1]}
C {devices/iopin.sym} 1400 -480 0 0 {name=P_uio_in_2 lab=uio_in[2]}
C {devices/iopin.sym} 1400 -460 0 0 {name=P_uio_in_3 lab=uio_in[3]}
C {devices/iopin.sym} 1400 -440 0 0 {name=P_uio_in_4 lab=uio_in[4]}
C {devices/iopin.sym} 1400 -420 0 0 {name=P_uio_in_5 lab=uio_in[5]}
C {devices/iopin.sym} 1400 -400 0 0 {name=P_uio_in_6 lab=uio_in[6]}
C {devices/iopin.sym} 1400 -380 0 0 {name=P_uio_in_7 lab=uio_in[7]}
C {devices/iopin.sym} 1400 -360 0 0 {name=P_uio_oe_0 lab=uio_oe[0]}
C {devices/iopin.sym} 1400 -340 0 0 {name=P_uio_oe_1 lab=uio_oe[1]}
C {devices/iopin.sym} 1400 -320 0 0 {name=P_uio_oe_2 lab=uio_oe[2]}
C {devices/iopin.sym} 1400 -300 0 0 {name=P_uio_oe_3 lab=uio_oe[3]}
C {devices/iopin.sym} 1400 -280 0 0 {name=P_uio_oe_4 lab=uio_oe[4]}
C {devices/iopin.sym} 1400 -260 0 0 {name=P_uio_oe_5 lab=uio_oe[5]}
C {devices/iopin.sym} 1400 -240 0 0 {name=P_uio_oe_6 lab=uio_oe[6]}
C {devices/iopin.sym} 1400 -220 0 0 {name=P_uio_oe_7 lab=uio_oe[7]}
C {devices/iopin.sym} 1400 -200 0 0 {name=P_uio_out_0 lab=uio_out[0]}
C {devices/iopin.sym} 1400 -180 0 0 {name=P_uio_out_1 lab=uio_out[1]}
C {devices/iopin.sym} 1400 -160 0 0 {name=P_uio_out_2 lab=uio_out[2]}
C {devices/iopin.sym} 1400 -140 0 0 {name=P_uio_out_3 lab=uio_out[3]}
C {devices/iopin.sym} 1400 -120 0 0 {name=P_uio_out_4 lab=uio_out[4]}
C {devices/iopin.sym} 1400 -100 0 0 {name=P_uio_out_5 lab=uio_out[5]}
C {devices/iopin.sym} 1400 -80 0 0 {name=P_uio_out_6 lab=uio_out[6]}
C {devices/iopin.sym} 1400 -60 0 0 {name=P_uio_out_7 lab=uio_out[7]}
C {devices/iopin.sym} 1400 -40 0 0 {name=P_uo_out_0 lab=uo_out[0]}
C {devices/iopin.sym} 1400 -20 0 0 {name=P_uo_out_1 lab=uo_out[1]}
C {devices/iopin.sym} 1520 -800 0 0 {name=P_uo_out_2 lab=uo_out[2]}
C {devices/iopin.sym} 1520 -780 0 0 {name=P_uo_out_3 lab=uo_out[3]}
C {devices/iopin.sym} 1520 -760 0 0 {name=P_uo_out_4 lab=uo_out[4]}
C {devices/iopin.sym} 1520 -740 0 0 {name=P_uo_out_5 lab=uo_out[5]}
C {devices/iopin.sym} 1520 -720 0 0 {name=P_uo_out_6 lab=uo_out[6]}
C {devices/iopin.sym} 1520 -700 0 0 {name=P_uo_out_7 lab=uo_out[7]}
