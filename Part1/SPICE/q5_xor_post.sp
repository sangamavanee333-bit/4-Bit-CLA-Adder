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

M1000 out a_21_n18# in_2 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0.162p ps=1.62u
M1001 out in_2 in_1 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=0.405p ps=2.7u
M1002 a_21_n18# in_1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0.162p ps=1.62u
M1003 in_2 in_1 out vdd CMOSP W=0.99u L=0.18u ad=0.4455p pd=2.88u as=0p ps=0u
M1004 a_21_n18# in_1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0.405p ps=2.7u
M1005 out in_2 a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
C0 vdd out 0.04fF
C1 in_2 in_1 0.69fF
C2 gnd a_21_n18# 0.09fF
C3 vdd a_21_n18# 0.02fF
C4 out a_21_n18# 0.48fF
C5 vdd in_2 0.99fF
C6 out in_2 0.35fF
C7 vdd in_1 1.47fF
C8 a_21_n18# in_2 0.01fF
C9 gnd Gnd 0.78fF
C10 out Gnd 0.35fF
C11 a_21_n18# Gnd 0.74fF
C12 in_2 Gnd 0.33fF
C13 in_1 Gnd 0.10fF
C14 vdd Gnd 5.44fF


VA in_1 0 PULSE(0 {SUPPLY} 1n 50p 50p 1n 2n)
VB in_2 0 PULSE(0 {SUPPLY} 1.5n 50p 50p 2n 4n)

XL1 out out_load VDD 0 INV_LOAD

.tran 1p 8n

.control
run
meas tran tplh trig v(in_1) val=0.9 rise=1 targ v(out) val=0.9 rise=1
meas tran tphl trig v(in_2) val=0.9 rise=1 targ v(out) val=0.9 fall=1
let tpd_avg = (tphl + tplh)/2
print tpd_avg
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Post-Xor"
plot v(in_1) v(in_2)+2 v(out)+4
.endc
.end
