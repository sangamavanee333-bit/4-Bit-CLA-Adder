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

M1000 a_16_0# in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=1.798p ps=9.72u
M1001 out a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=1.11p ps=7.38u
M1002 a_16_n67# clock a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1003 gnd clock a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1004 a_66_0# clock a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1005 out a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1006 a_45_n69# a_16_n67# a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1007 a_66_n69# a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1008 vdd clock a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1009 a_16_n67# in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1010 a_66_0# a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
C0 a_16_n67# gnd 0.06fF
C1 clock a_37_n69# 0.30fF
C2 out gnd 0.01fF
C3 clock vdd 0.13fF
C4 clock in 0.25fF
C5 a_66_0# vdd 0.19fF
C6 a_16_n67# a_37_n69# 0.15fF
C7 a_16_n67# vdd 0.10fF
C8 a_37_n69# vdd 0.19fF
C9 out vdd 0.10fF
C10 clock a_66_0# 0.20fF
C11 a_66_0# gnd 0.01fF
C12 in vdd 0.11fF
C13 a_16_n67# clock 0.38fF
C14 gnd Gnd 0.75fF
C15 out Gnd 0.69fF
C16 a_37_n69# Gnd 1.11fF
C17 a_16_n67# Gnd 1.07fF
C18 clock Gnd 1.07fF
C19 in Gnd 0.40fF
C20 a_66_0# Gnd 1.11fF
C21 vdd Gnd 3.73fF


VCLK clock 0 PULSE(0 {SUPPLY} 0 25p 25p 450p 1n)
VD in 0 PULSE(0 {SUPPLY} 1.5n 50p 50p 2n 4n)

XL1 out out_load VDD 0 INV_LOAD

.tran 1p 7n

.control
run
meas tran tcq_lh trig v(clock) val=0.9 td=1.9n rise=1 targ v(out) val=0.9 td=1.9n rise=1
meas tran tcq_hl trig v(clock) val=0.9 td=3.9n rise=1 targ v(out) val=0.9 td=3.9n fall=1
let tpd_avg = (tcq_lh + tcq_hl)/2
print tpd_avg
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Post-Dff"
plot v(clock) v(in)+2 v(out)+4
.endc
.end
