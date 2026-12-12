v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -170 10 -170 30 {lab=0}
N -170 -80 -170 -50 {lab=vdd}
N -10 -80 -10 -40 {lab=vdd}
N -10 -10 30 -10 {lab=vdd}
N 30 -60 30 -10 {lab=vdd}
N -10 -60 30 -60 {lab=vdd}
N -70 -10 -50 -10 {lab=#net1}
N -70 -10 -70 30 {lab=#net1}
N -70 30 -10 30 {lab=#net1}
N -10 20 -10 30 {lab=#net1}
N -10 30 -10 40 {lab=#net1}
N -10 100 -10 110 {lab=0}
C {sky130_fd_pr/pfet_01v8.sym} -30 -10 0 0 {name=M1
W=1
L=1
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
C {vsource.sym} -170 -20 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} -170 30 0 0 {name=l1 lab=0}
C {lab_wire.sym} -170 -60 0 0 {name=p1 sig_type=std_logic lab=vdd}
C {lab_wire.sym} -10 -70 0 0 {name=p2 sig_type=std_logic lab=vdd}
C {isource.sym} -10 70 0 0 {name=I0 value=1u}
C {gnd.sym} -10 110 0 0 {name=l2 lab=0}
C {sky130_fd_pr/corner.sym} -140 200 0 0 {name=CORNER only_toplevel=true corner=ff}
C {devices/code_shown.sym} 140 20 0 0 {name=NGSPICE
only_toplevel=true
value="
.control
save @m.xm1.msky130_fd_pr__pfet_01v8[vth]
save @m.xm1.msky130_fd_pr__pfet_01v8[id]
save @m.xm1.msky130_fd_pr__pfet_01v8[vgs]
save @m.xm1.msky130_fd_pr__pfet_01v8[vds]

op

print @m.xm1.msky130_fd_pr__pfet_01v8[vth]
print @m.xm1.msky130_fd_pr__pfet_01v8[id]
print @m.xm1.msky130_fd_pr__pfet_01v8[vgs]
print @m.xm1.msky130_fd_pr__pfet_01v8[vds]

.endc
"}
