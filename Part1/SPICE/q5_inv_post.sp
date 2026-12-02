.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.subckt INV_LOAD IN OUT VDD GND
MP_LOAD OUT IN VDD VDD CMOSP W=1.8u L=0.18u
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
.ends INV_LOAD

M1000 out in vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0.486p ps=2.88u
M1001 out in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0.2349p ps=1.98u
C0 vdd out 0.11fF
C1 gnd out 0.12fF
C2 vdd in 0.11fF
C3 in out 0.07fF
C4 gnd Gnd 0.23fF
C5 out Gnd 0.22fF
C6 in Gnd 0.14fF
C7 vdd Gnd 0.91fF


VIN in 0 PULSE(0 {SUPPLY} 1n 50p 50p 1n 2n)

XL1 out out_load VDD 0 INV_LOAD

.tran 1p 5n

.control
run
meas tran tphl trig v(in) val=0.9 rise=1 targ v(out) val=0.9 fall=1
meas tran tplh trig v(in) val=0.9 fall=1 targ v(out) val=0.9 rise=1
let tpd_avg = (tphl + tplh)/2
print tpd_avg
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Post-Inv"
plot v(in) v(out)+2
.endc
.end
