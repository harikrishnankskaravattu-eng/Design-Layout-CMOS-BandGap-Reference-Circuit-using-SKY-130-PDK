v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -190 20 -150 20 {lab=vctat}
N -190 -30 -190 20 {lab=vctat}
N -190 -30 -110 -30 {lab=vctat}
N 10 20 60 20 {lab=ve2}
N 10 -30 10 20 {lab=ve2}
N 10 -30 100 -30 {lab=ve2}
N 100 -30 100 -10 {lab=ve2}
N -110 -30 -110 -10 {lab=vctat}
N -110 50 -110 70 {lab=0}
N 100 50 100 70 {lab=0}
N -110 20 -70 20 {lab=0}
N -70 20 -70 60 {lab=0}
N -110 60 -70 60 {lab=0}
N 100 20 140 20 {lab=0}
N 140 20 140 60 {lab=0}
N 100 60 140 60 {lab=0}
N -110 -100 -110 -30 {lab=vctat}
N 100 -100 100 -30 {lab=ve2}
N -110 -160 100 -160 {lab=vdd}
N -10 -200 -10 -160 {lab=vdd}
N -10 -300 -10 -260 {lab=0}
N -10 -300 50 -300 {lab=0}
N 50 -300 50 -270 {lab=0}
C {sky130_fd_pr/npn_05v5.sym} -130 20 0 0 {name=Q1
model=npn_05v5_w1p00l2p00 m=1
spiceprefix=X
}
C {sky130_fd_pr/npn_05v5.sym} 80 20 0 0 {name=Q2
model=npn_05v5_w1p00l2p00 m=8
spiceprefix=X
}
C {gnd.sym} -110 70 0 0 {name=l1 lab=0}
C {gnd.sym} 100 70 0 0 {name=l2 lab=0}
C {isource.sym} -110 -130 0 0 {name=I0 value=10u}
C {isource.sym} 100 -130 0 0 {name=I1 value=10u}
C {vsource.sym} -10 -230 2 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} 50 -270 0 0 {name=l3 lab=0}
C {lab_wire.sym} -10 -180 0 0 {name=p3 sig_type=std_logic lab=vdd}
C {devices/code_shown.sym} 430 0 0 0 {name=NGSPICE
only_toplevel=true
value="
Bptat vptat 0 V=v(vctat)-v(ve2)
.control
save all
dc temp -40 125 1
let ctat = v(vctat)
let dvbe = v(vptat)
let k = (ctat[0]-ctat[165])/(dvbe[165]-dvbe[0])
let ptat = k*dvbe
let vref = ctat+ptat
print k
print v(vptat)
print v(cptat)
plot v(vptat)
plot v(vctat)
plot ctat ptat
plot vref

.endc
" }
C {sky130_fd_pr/corner.sym} 280 0 0 0 {name=CORNER only_toplevel=true corner=tt}
C {lab_wire.sym} -110 -60 0 0 {name=p1 sig_type=std_logic lab=vctat}
C {lab_wire.sym} 100 -60 0 0 {name=p2 sig_type=std_logic lab=ve2}
