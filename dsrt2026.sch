v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 30 -30 30 0 {lab=#net1}
N -300 -30 30 -30 {lab=#net1}
N -300 -30 -300 90 {lab=#net1}
N 30 80 30 100 {lab=out}
N -60 130 -10 130 {lab=in}
N -60 80 -60 130 {lab=in}
N -60 30 -10 30 {lab=in}
N -170 80 -170 90 {lab=in}
N -170 80 -60 80 {lab=in}
N -60 30 -60 80 {lab=in}
N 30 30 80 30 {lab=#net1}
N 30 -30 80 -30 {lab=#net1}
N 80 -30 80 30 {lab=#net1}
N -300 150 -300 170 {lab=GND}
N -170 170 30 170 {lab=GND}
N 30 150 30 170 {lab=GND}
N -170 150 -170 170 {lab=GND}
N -300 170 -170 170 {lab=GND}
N 30 130 80 130 {lab=GND}
N 80 130 80 170 {lab=GND}
N 30 170 80 170 {lab=GND}
N 30 80 110 80 {lab=out}
N 30 60 30 80 {lab=out}
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 10 130 0 0 {name=M1
W=9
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
C {/foss/pdks/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 10 30 0 0 {name=M2
W=27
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
C {vsource.sym} -300 120 0 0 {name=V1 value=1.8}
C {vsource.sym} -170 120 0 0 {name=V2 value=0 savecurrent=false}
C {lab_pin.sym} -170 80 0 0 {name=p1 sig_type=std_logic lab=in
}
C {lab_pin.sym} 110 80 2 0 {name=p2 sig_type=std_logic lab=out
}
C {gnd.sym} -230 170 0 0 {name=l1 lab=GND
}
C {code.sym} -450 -10 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value=".lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.param mc_mm switch=0
.param mc_pr switch=1
"}
C {code_shown.sym} 140 -10 0 0 {name=spice only_toplevel=false value="
.option wnflag=0
.option savecurrents
.control
save all
dc v2 0 1.8 0.01
plot in out
op
.endc

"}
