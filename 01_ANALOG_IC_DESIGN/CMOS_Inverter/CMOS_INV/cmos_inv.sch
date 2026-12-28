v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -140 -30 -140 70 {lab=vout}
N -220 -60 -180 -60 {lab=vin}
N -220 -60 -220 100 {lab=vin}
N -220 100 -180 100 {lab=vin}
N -140 20 -60 20 {lab=vout}
N -280 20 -220 20 {lab=vin}
N -140 -140 -140 -90 {lab=vdd}
N -140 130 -140 170 {lab=0}
N -140 -60 -110 -60 {lab=vdd}
N -110 -110 -110 -60 {lab=vdd}
N -140 -110 -110 -110 {lab=vdd}
N -140 100 -110 100 {lab=0}
N -110 100 -110 150 {lab=0}
N -140 150 -110 150 {lab=0}
C {sky130_fd_pr/nfet_01v8.sym} -160 100 0 0 {name=M1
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
C {sky130_fd_pr/pfet_01v8.sym} -160 -60 0 0 {name=M2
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
model=pfet_01v8
spiceprefix=X
}
C {vsource.sym} -570 120 0 0 {name=Vin value="PULSE(0 1.8 1ns 1ns 1ns 5ns 10ns)" savecurrent=false}
C {vsource.sym} -580 -40 0 0 {name=Vdd value=1.8 savecurrent=false}
C {lab_pin.sym} -140 -140 0 0 {name=p1 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -280 20 0 0 {name=p2 sig_type=std_logic lab=vin}
C {lab_pin.sym} -60 20 0 1 {name=p3 sig_type=std_logic lab=vout}
C {lab_pin.sym} -570 90 0 0 {name=p4 sig_type=std_logic lab=vin}
C {lab_pin.sym} -580 -70 0 0 {name=p5 sig_type=std_logic lab=vdd}
C {gnd.sym} -580 -10 0 0 {name=l1 lab=0}
C {gnd.sym} -570 150 0 0 {name=l2 lab=0}
C {gnd.sym} -140 170 0 0 {name=l3 lab=0}
C {code_shown.sym} -910 -160 0 0 {name=s1 only_toplevel=false value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.tran 0.1n 100n
.save all
"}
