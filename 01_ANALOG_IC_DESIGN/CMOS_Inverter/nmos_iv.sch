v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -140 70 -140 90 {lab=0}
N 180 70 180 90 {lab=0}
N 20 70 20 90 {lab=0}
N 20 40 30 40 {lab=0}
N 30 40 30 80 {lab=0}
N 20 80 30 80 {lab=0}
N 180 -20 180 10 {lab=#net1}
N 20 -20 180 -20 {lab=#net1}
N 20 -20 20 10 {lab=#net1}
N -140 -20 -140 10 {lab=#net2}
N -140 -20 -20 -20 {lab=#net2}
N -20 -20 -20 40 {lab=#net2}
C {vsource.sym} -140 40 0 0 {name=Vgs value=1.0 savecurrent=false}
C {vsource.sym} 180 40 0 0 {name=Vds value=1.0 savecurrent=false}
C {gnd.sym} 20 90 0 0 {name=l1 lab=0}
C {code_shown.sym} -410 -70 0 0 {name=s1 only_toplevel=false value=".dc Vds 0 1.8 0.02 Vgs 0.4 1.8 0.2 
.control
save all
run
plot -i(Vds)
.endc"}
C {sky130_fd_pr/nfet_01v8.sym} 0 40 0 0 {name=M1
W=1
L=0.15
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
C {sky130_fd_pr/corner.sym} -420 80 0 0 {name=CORNER only_toplevel=false corner=tt}
C {gnd.sym} -140 90 0 0 {name=l2 lab=0}
C {gnd.sym} 180 90 0 0 {name=l3 lab=0}
