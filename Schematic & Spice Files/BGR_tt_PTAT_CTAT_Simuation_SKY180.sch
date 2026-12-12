v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -210 60 -170 60 {lab=vctat}
N -210 10 -210 60 {lab=vctat}
N -210 10 -130 10 {lab=vctat}
N -10 60 40 60 {lab=ve2}
N -10 10 -10 60 {lab=ve2}
N -10 10 80 10 {lab=ve2}
N 80 10 80 30 {lab=ve2}
N -130 10 -130 30 {lab=vctat}
N -130 90 -130 110 {lab=0}
N 80 90 80 110 {lab=0}
N -130 60 -90 60 {lab=0}
N -90 60 -90 100 {lab=0}
N -130 100 -90 100 {lab=0}
N 80 60 120 60 {lab=0}
N 120 60 120 100 {lab=0}
N 80 100 120 100 {lab=0}
N -520 -100 -520 -80 {lab=0}
N -520 -190 -520 -160 {lab=vdd}
N -340 -70 -340 -50 {lab=pb}
N -400 -100 -380 -100 {lab=pb}
N -400 -100 -400 -60 {lab=pb}
N -400 -60 -340 -60 {lab=pb}
N -340 -190 -340 -130 {lab=vdd}
N -520 -190 -340 -190 {lab=vdd}
N -370 -20 -360 -20 {lab=0}
N -370 -20 -370 -10 {lab=0}
N -340 10 -340 50 {lab=0}
N -380 -100 -170 -100 {lab=pb}
N -170 -100 40 -100 {lab=pb}
N -340 -190 80 -190 {lab=vdd}
N 80 -190 80 -130 {lab=vdd}
N -130 -190 -130 -130 {lab=vdd}
N -130 -70 -130 10 {lab=vctat}
N 80 -70 80 10 {lab=ve2}
C {sky130_fd_pr/npn_05v5.sym} -150 60 0 0 {name=Q1
model=npn_05v5_w1p00l2p00 m=1
spiceprefix=X
}
C {sky130_fd_pr/npn_05v5.sym} 60 60 0 0 {name=Q2
model=npn_05v5_w1p00l2p00 m=8
spiceprefix=X
}
C {gnd.sym} -130 110 0 0 {name=l1 lab=0}
C {gnd.sym} 80 110 0 0 {name=l2 lab=0}
C {devices/code_shown.sym} 430 0 0 0 {name=NGSPICE
only_toplevel=true
value="
.control
save all

dc temp -40 125 1

let ctat = v(vctat)
let ptat = v(vctat)-v(ve2)

let k = (ctat[0]-ctat[165])/(ptat[165]-ptat[0])

let ptat_scaled = k*ptat
let vref = ctat+ptat_scaled

print k
print ctat
print ptat
print ptat_scaled
print vref

plot ctat ptat
plot ctat ptat_scaled
plot vref
plot ctat ptat_scaled vref

.endc
" }
C {sky130_fd_pr/corner.sym} 280 0 0 0 {name=CORNER only_toplevel=true corner=ss}
C {lab_wire.sym} -130 -20 0 0 {name=p1 sig_type=std_logic lab=vctat}
C {lab_wire.sym} 80 -20 0 0 {name=p2 sig_type=std_logic lab=ve2}
C {vsource.sym} -520 -130 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -520 -80 0 0 {name=l4 lab=0}
C {lab_wire.sym} -520 -180 0 0 {name=p4 sig_type=std_logic lab=vdd}
C {sky130_fd_pr/pfet3_01v8.sym} -360 -100 0 0 {name=M1
W=1
L=1
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} -340 -20 0 0 {name=R1
L=20.85
model=res_xhigh_po_1p41
spiceprefix=X
mult=1}
C {gnd.sym} -370 -10 0 0 {name=l3 lab=0}
C {gnd.sym} -340 50 0 0 {name=l5 lab=0}
C {lab_wire.sym} -380 -60 2 0 {name=p5 sig_type=std_logic lab=pb}
C {sky130_fd_pr/pfet3_01v8.sym} -150 -100 0 0 {name=M2
W=1
L=1
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 60 -100 0 0 {name=M3
W=1
L=1
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
