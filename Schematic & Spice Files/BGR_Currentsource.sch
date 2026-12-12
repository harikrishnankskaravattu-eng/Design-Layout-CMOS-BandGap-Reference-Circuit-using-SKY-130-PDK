v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -120 0 -120 20 {lab=0}
N -120 -90 -120 -60 {lab=vdd}
N 60 30 60 50 {lab=pb}
N 0 0 20 0 {lab=pb}
N 0 0 0 40 {lab=pb}
N 0 40 60 40 {lab=pb}
N 60 -90 60 -30 {lab=vdd}
N -120 -90 60 -90 {lab=vdd}
N 30 80 40 80 {lab=0}
N 30 80 30 90 {lab=0}
N 60 110 60 150 {lab=0}
C {vsource.sym} -120 -30 0 0 {name=V2 value=1.8 savecurrent=false}
C {gnd.sym} -120 20 0 0 {name=l4 lab=0}
C {lab_wire.sym} -120 -80 0 0 {name=p4 sig_type=std_logic lab=vdd}
C {sky130_fd_pr/pfet3_01v8.sym} 40 0 0 0 {name=M1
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
C {sky130_fd_pr/res_xhigh_po_1p41.sym} 60 80 0 0 {name=R1
L=20.85
model=res_xhigh_po_1p41
spiceprefix=X
mult=1}
C {gnd.sym} 30 90 0 0 {name=l3 lab=0}
C {gnd.sym} 60 150 0 0 {name=l1 lab=0}
C {devices/code_shown.sym} 200 -70 0 0 {name=NGSPICE
only_toplevel=true
value="

.control
save all

* Temperature sweep: -40C to 125C, step 5C

let vpb_sweep = vector(34)
let ires_sweep = vector(34)
let id_sweep = vector(34)
let vth_sweep = vector(34)
let gm_sweep = vector(34)
let gds_sweep = vector(34)

let idx = 0

foreach t -40 -35 -30 -25 -20 -15 -10 -5 0 5 10 15 20 25 30 35 40 45 50 55 60 65 70 75 80 85 90 95 100 105 110 115 120 125

    set temp=$t
    op

    let vpb_sweep[idx] = v(pb)
    let ires_sweep[idx] = v(pb)/29.57k
    let id_sweep[idx] = abs(@m.xm1.msky130_fd_pr__pfet_01v8[id])
    let vth_sweep[idx] = @m.xm1.msky130_fd_pr__pfet_01v8[vth]
    let gm_sweep[idx] = @m.xm1.msky130_fd_pr__pfet_01v8[gm]
    let gds_sweep[idx] = @m.xm1.msky130_fd_pr__pfet_01v8[gds]

    let idx = idx + 1

end

* Temperature vector
let temp_sweep = vector(34)
let idx = 0

foreach t -40 -35 -30 -25 -20 -15 -10 -5 0 5 10 15 20 25 30 35 40 45 50 55 60 65 70 75 80 85 90 95 100 105 110 115 120 125

    let temp_sweep[idx] = $t
    let idx = idx + 1

end

* Display complete results
print temp_sweep
print vpb_sweep
print ires_sweep
print id_sweep
print vth_sweep
print gm_sweep
print gds_sweep

* Plot 1: Bias voltage versus temperature
plot vpb_sweep vs temp_sweep

* Plot 2: Estimated resistor current versus temperature
plot ires_sweep vs temp_sweep



.endc
" }
C {sky130_fd_pr/corner.sym} -370 -60 0 0 {name=CORNER only_toplevel=true corner=ff}
C {lab_wire.sym} 20 40 2 0 {name=p1 sig_type=std_logic lab=pb}
