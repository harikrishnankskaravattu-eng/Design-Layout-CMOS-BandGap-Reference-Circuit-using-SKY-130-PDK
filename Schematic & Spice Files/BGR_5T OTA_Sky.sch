v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -240 -170 -240 -50 {lab=#net1}
N -200 -200 -20 -200 {lab=#net1}
N 20 -170 20 -50 {lab=#net2}
N -240 -270 -240 -230 {lab=vdd}
N -240 -270 20 -270 {lab=vdd}
N 20 -270 20 -230 {lab=vdd}
N -240 10 -240 50 {lab=#net3}
N -240 50 20 50 {lab=#net3}
N 20 10 20 50 {lab=#net3}
N -110 -200 -110 -120 {lab=#net1}
N -240 -120 -110 -120 {lab=#net1}
N 20 -270 340 -270 {lab=vdd}
N 340 -270 340 -140 {lab=vdd}
N 20 -110 300 -110 {lab=#net2}
N 90 10 120 10 {lab=#net2}
N 90 -110 90 10 {lab=#net2}
N 180 10 200 10 {lab=#net4}
N 260 10 340 10 {lab=vout}
N 150 30 150 40 {lab=0}
N 20 -330 20 -270 {lab=vdd}
N 20 -410 20 -390 {lab=0}
N -490 200 -490 220 {lab=pb}
N -550 170 -530 170 {lab=pb}
N -550 170 -550 210 {lab=pb}
N -550 210 -490 210 {lab=pb}
N -100 50 -100 140 {lab=#net3}
N 340 -80 340 140 {lab=vout}
N -490 -270 -490 140 {lab=vdd}
N -100 170 -20 170 {lab=0}
N -20 170 -20 250 {lab=0}
N -100 200 -100 250 {lab=0}
N -100 250 -20 250 {lab=0}
N -100 250 -100 320 {lab=0}
N -490 280 -490 320 {lab=0}
N -510 250 -510 320 {lab=0}
N -510 320 -490 320 {lab=0}
N 340 200 340 320 {lab=0}
N 340 170 430 170 {lab=0}
N 430 170 430 260 {lab=0}
N 340 260 430 260 {lab=0}
N -100 320 -100 350 {lab=0}
N -240 -20 20 -20 {lab=0}
N -120 -20 -120 -0 {lab=0}
N 0 170 300 170 {lab=vb}
N -530 170 -390 170 {lab=pb}
N -350 70 -350 140 {lab=vdd}
N -490 70 -350 70 {lab=vdd}
N -490 -270 -240 -270 {lab=vdd}
N -230 170 -200 170 {lab=0}
N -230 200 -230 320 {lab=0}
N -490 320 340 320 {lab=0}
N -200 170 -160 170 {lab=0}
N -160 170 -160 250 {lab=0}
N -230 250 -160 250 {lab=0}
N -280 170 -270 170 {lab=vb}
N -280 100 -280 170 {lab=vb}
N -280 100 -230 100 {lab=vb}
N -230 100 -230 140 {lab=vb}
N -350 200 -350 240 {lab=vb}
N -350 240 -280 240 {lab=vb}
N -280 170 -280 240 {lab=vb}
N -140 170 -140 270 {lab=vb}
N -320 270 -140 270 {lab=vb}
N -320 240 -320 270 {lab=vb}
N -310 -20 -280 -20 {lab=vin}
N 60 -20 80 -20 {lab=vip}
N 80 -20 80 40 {lab=vip}
N 340 10 520 10 {lab=vout}
N 520 10 520 60 {lab=vout}
N 520 120 520 190 {lab=0}
N 80 100 80 120 {lab=0}
N -310 40 -310 60 {lab=vout}
N -370 -20 -310 -20 {lab=vin}
N -450 -20 -430 -20 {lab=0}
N -450 -20 -450 -0 {lab=0}
C {sky130_fd_pr/pfet3_01v8.sym} -220 -200 0 1 {name=M3
W=4.1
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
C {sky130_fd_pr/pfet3_01v8.sym} 0 -200 0 0 {name=M4
W=4.1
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
C {sky130_fd_pr/nfet_01v8.sym} -260 -20 0 0 {name=M1
W=0.85
L=1
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 40 -20 0 1 {name=M2
W=0.85
L=1
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 320 -110 0 0 {name=M6
W=4.1
L=1
body=VDD
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 320 170 0 0 {name=M8
W=0.53
L=1
nf=1 
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/cap_mim_m3_1.sym} 230 10 3 0 {name=Cc model=cap_mim_m3_1 W=25 L=25 MF=2 spiceprefix=X}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} 150 10 3 0 {name=Rz
L=11.3
model=res_xhigh_po_1p41
spiceprefix=X
mult=1}
C {gnd.sym} 150 40 0 0 {name=l1 lab=0}
C {vsource.sym} 20 -360 2 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} 20 -410 2 0 {name=l2 lab=0}
C {sky130_fd_pr/pfet3_01v8.sym} -510 170 0 0 {name=M7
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
C {sky130_fd_pr/res_xhigh_po_1p41.sym} -490 250 0 0 {name=R2
L=208.9
model=res_xhigh_po_1p41
spiceprefix=X
mult=1}
C {gnd.sym} -100 350 0 0 {name=l3 lab=0}
C {lab_wire.sym} -530 210 2 0 {name=p1 sig_type=std_logic lab=pb}
C {sky130_fd_pr/nfet_01v8.sym} -120 170 0 0 {name=M5
W=0.53
L=1
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {gnd.sym} -120 0 0 0 {name=l4 lab=0}
C {sky130_fd_pr/pfet3_01v8.sym} -370 170 0 0 {name=M9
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
C {sky130_fd_pr/nfet_01v8.sym} -250 170 0 0 {name=M10
W=0.53
L=1
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_wire.sym} -310 240 2 0 {name=p3 sig_type=std_logic lab=vb}
C {lab_wire.sym} 10 170 2 0 {name=p2 sig_type=std_logic lab=vb}
C {lab_wire.sym} -300 -20 2 0 {name=p4 sig_type=std_logic lab=vin}
C {lab_wire.sym} 80 30 0 0 {name=p5 sig_type=std_logic lab=vip}
C {devices/code_shown.sym} 740 20 0 0 {name=NGSPICE
only_toplevel=true
value="
.control
save all
option temp=-40
op
print v(vout) v(vb) v(pb)
ac dec 50 0.1 100meg
let g = vdb(vout)
let ph = 180/pi*cph(v(vout))
meas ac a0 find g at=1
meas ac ugf when g=0 cross=1
meas ac phu find ph when g=0 cross=1
print 180+phu
print op1.v1#branch*(-1.8)
plot g
plot ph
.endc

" }
C {sky130_fd_pr/corner.sym} 710 -180 0 0 {name=CORNER only_toplevel=true corner=ff}
C {capa.sym} 520 90 0 0 {name=C1
m=1
value=5p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 520 190 0 0 {name=l5 lab=0}
C {lab_wire.sym} 520 10 2 0 {name=p6 sig_type=std_logic lab=vout}
C {vsource.sym} 80 70 0 0 {name=V2 value=	"0.9 ac 1" savecurrent=false}
C {gnd.sym} 80 120 0 0 {name=l6 lab=0}
C {ind.sym} -310 10 2 0 {name=L7
m=1
value=1G
footprint=1206
device=inductor}
C {lab_wire.sym} -310 50 2 0 {name=p7 sig_type=std_logic lab=vout}
C {capa.sym} -400 -20 1 0 {name=C2
m=1
value=1
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} -450 0 0 0 {name=l8 lab=0}
C {lab_wire.sym} 20 -300 2 0 {name=p8 sig_type=std_logic lab=vdd}
