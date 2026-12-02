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

M1000 out a_8_n53# gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2673p pd=2.16u as=0.5184p ps=3.06u
M1001 a_8_n53# in_1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=1.215p ps=6.3u
M1002 gnd in_2 a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.5184p ps=2.88u
M1003 vdd in_2 a_8_n53# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1004 out a_8_n53# vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1005 a_16_n53# in_1 a_8_n53# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
C0 in_1 vdd 0.11fF
C1 in_2 vdd 0.06fF
C2 a_8_n53# gnd 0.03fF
C3 in_2 in_1 0.10fF
C4 a_8_n53# vdd 0.14fF
C5 a_8_n53# in_1 0.15fF
C6 out gnd 0.05fF
C7 a_8_n53# in_2 0.39fF
C8 out vdd 0.10fF
C9 gnd Gnd 0.28fF
C10 out Gnd 0.53fF
C11 a_8_n53# Gnd 0.80fF
C12 in_2 Gnd 0.36fF
C13 in_1 Gnd 0.29fF
C14 vdd Gnd 1.55fF


VA in_1 0 PULSE(0 {SUPPLY} 1n 50p 50p 1n 2n)
VB in_2 0 PULSE(0 {SUPPLY} 1.5n 50p 50p 2n 4n)

XL1 out out_load VDD 0 INV_LOAD

.tran 1p 8n

.control
run
meas tran tplh trig v(in_2) val=0.9 rise=1 targ v(out) val=0.9 rise=1
meas tran tphl trig v(in_1) val=0.9 fall=1 targ v(out) val=0.9 fall=1
let tpd_avg = (tphl + tplh)/2
print tpd_avg
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Post-Generate"
plot v(in_1) v(in_2)+2 v(out)+4
.endc
.end
